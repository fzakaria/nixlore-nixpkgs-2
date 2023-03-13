From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mermerd: init at 0.6.1.
Date: Mon, 13 Mar 2023 14:47:34 +0000
Message-ID: <220969.rc1134086642@nixpkgs.nixlore.dev>
In-Reply-To: <220969.patch.0f695a44a5f9@nixpkgs.nixlore.dev>
References: <220969@nixpkgs.nixlore.dev> <220969.patch.0f695a44a5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220969#discussion_r1134086642
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/mermerd/default.nix b/pkgs/development/tools/database/mermerd/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorHash = "sha256-h1jSPJYFJKkP8kNfD8bn8cmaqVZ20K+S6czau8DnauQ=";
> +
> +  # the tests expect a database to be running
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Create Mermaid-Js ERD diagrams from existing tables";
> +    homepage = "https://github.com/KarnerTh/mermerd";

Tools (e.g., `nix-update`) could add a link to the changelog in the commit messages and/or the PR description if `changelog = ....` is part of meta.

```suggestion
    homepage = "https://github.com/KarnerTh/mermerd";
    changelog = "https://github.com/KarnerTh/mermerd/releases/tag/v${version}";
```
