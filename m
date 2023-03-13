From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mermerd: init at 0.6.1.
Date: Mon, 13 Mar 2023 14:47:28 +0000
Message-ID: <220969.rc1134086149@nixpkgs.nixlore.dev>
In-Reply-To: <220969.patch.0f695a44a5f9@nixpkgs.nixlore.dev>
References: <220969@nixpkgs.nixlore.dev> <220969.patch.0f695a44a5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220969#discussion_r1134086149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/mermerd/default.nix b/pkgs/development/tools/database/mermerd/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "mermerd";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "KarnerTh";
> +    repo = "mermerd";
> +    rev = "v${version}";
> +    sha256 = "sha256-mQIHv3KjUCtXhzbqBNuooCH7b/LXVUHTZO5n0CJym/A=";

SRI hashes are preferred nowadays.

```suggestion
    hash = "sha256-mQIHv3KjUCtXhzbqBNuooCH7b/LXVUHTZO5n0CJym/A=";
```
