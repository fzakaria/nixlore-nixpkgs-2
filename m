From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vanity-hash: init at 2020-02-26
Date: Sun, 30 Aug 2020 09:00:50 +0000
Message-ID: <95717.rc479743009@nixpkgs.nixlore.dev>
In-Reply-To: <95717.patch.c004bcab9ca4@nixpkgs.nixlore.dev>
References: <95717@nixpkgs.nixlore.dev> <95717.patch.c004bcab9ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95717#discussion_r479743009
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-vanity-hash/default.nix b/pkgs/applications/version-management/git-and-tools/git-vanity-hash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/doc/git-vanity-hash
> +    cp README.md $out/share/doc/git-vanity-hash
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/prasmussen/git-vanity-hash";
> +    description = "tool for creating commit hashes with a specific prefix";

```suggestion
    description = "Tool for creating commit hashes with a specific prefix";
```
