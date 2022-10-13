From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-publish: init at 1.8.1
Date: Thu, 13 Oct 2022 18:25:08 +0000
Message-ID: <190309.rc994983689@nixpkgs.nixlore.dev>
In-Reply-To: <190309.patch.65e03bdb7670@nixpkgs.nixlore.dev>
References: <190309@nixpkgs.nixlore.dev> <190309.patch.65e03bdb7670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190309#discussion_r994983689
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-publish/default.nix b/pkgs/applications/version-management/git-and-tools/git-publish/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    pod2man git-publish.pod > git-publish.1
> +    install -Dm0644 git-publish.1 $out/share/man/man1/git-publish.1
> +  '';
> +
> +  meta = {
> +    description = "Prepare and store patch revisions as git tags";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.lheckemann ];

homepage ?
