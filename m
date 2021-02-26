From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-credential-gopass: init at 1.12.0
Date: Fri, 26 Feb 2021 14:31:48 +0000
Message-ID: <114457.rc583678820@nixpkgs.nixlore.dev>
In-Reply-To: <114457.patch.2700fd73aa49@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev> <114457.patch.2700fd73aa49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457#discussion_r583678820
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/git-credential-gopass --prefix PATH : "${lib.makeBinPath [ gopass ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Makes it possible for gopass to handle git credentials";
> +    homepage = "https://www.gopass.pw/";

```suggestion
    homepage = "https://github.com/gopasspw/git-credential-gopass";
```

the website doesn't show anything about this particular program. I think the github page should suffice for now.
