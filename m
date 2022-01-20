From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inklecate: switch to source release
Date: Thu, 20 Jan 2022 17:37:34 +0000
Message-ID: <154991.rc788998817@nixpkgs.nixlore.dev>
In-Reply-To: <154991.rc787033613@nixpkgs.nixlore.dev>
References: <154991@nixpkgs.nixlore.dev> <154991.rc787033613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154991#discussion_r788998817
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
> @@ -1,54 +1,42 @@
> [...]
> -    license         = licenses.mit;
> -    platforms       = platforms.unix;
> -    maintainers     = with maintainers; [ shreerammodi ];
> +    '';
> +    homepage = "https://www.inklestudios.com/ink/";
> +    downloadPage = "https://github.com/inkle/ink/";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

I've only seen this before with `ArchiSteamFarm` as @legendofmiracles mentioned, not sure what a proper fix would be. We could change the way we pin nuget dependencies as suggested, but I'm not sure how much sense that makes considering all other packages function as expected on different platforms. 

I'll look into this in the future, but I should mention that it currently has a fairly low priority for me because of the small amount of packages this influences. I think the solution used now is fine, although a bit ugly.
