From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Wed, 29 Mar 2023 13:47:05 +0000
Message-ID: <223554.rc1151971985@nixpkgs.nixlore.dev>
In-Reply-To: <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.patch.516ca7d8a332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1151971985
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  cmakeFlags = [ "-DUPDATE_CHECKER=OFF" ];
> +
> +  meta = with lib; {
> +    description = "Fast and beautiful note-taking app, Write down your thoughts";

```suggestion
    description = "A fast and beautiful note-taking app";
```
