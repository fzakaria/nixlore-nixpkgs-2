From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inklecate: switch to source release
Date: Wed, 19 Jan 2022 07:44:43 +0000
Message-ID: <154991.rc787424256@nixpkgs.nixlore.dev>
In-Reply-To: <154991.rc787033613@nixpkgs.nixlore.dev>
References: <154991@nixpkgs.nixlore.dev> <154991.rc787033613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154991#discussion_r787424256
X-GitHub-Login: c0bw3b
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

Indeed if there is no upstream support for ARM x64 platforms anyway I would be ok with that.
I'll commit my initial suggestion to your branch.
