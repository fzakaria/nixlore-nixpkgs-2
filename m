From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-credential-gopass: init at 1.12.0
Date: Fri, 26 Feb 2021 14:46:13 +0000
Message-ID: <114457.rc583689117@nixpkgs.nixlore.dev>
In-Reply-To: <114457.rc583678820@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev> <114457.rc583678820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457#discussion_r583689117
X-GitHub-Login: benneti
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

Very reasonable
