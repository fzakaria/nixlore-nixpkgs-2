From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: init at 1.13.2
Date: Sun, 19 Mar 2023 04:11:00 +0000
Message-ID: <221907.rc1141253045@nixpkgs.nixlore.dev>
In-Reply-To: <221907.patch.6f92449add95@nixpkgs.nixlore.dev>
References: <221907@nixpkgs.nixlore.dev> <221907.patch.6f92449add95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221907#discussion_r1141253045
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/remote-exec/default.nix b/pkgs/tools/misc/remote-exec/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "remote-exec";
> +  version = "1.13.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "remote-cli";
> +    repo  = "remote";
> +    rev   = "refs/tags/v${version}";
> +    hash  = "sha256-xaxkN6XukV9HiLYehwVTBZB8bUyjgpfg+pPfAGrOkgo=";

```suggestion
    owner = "remote-cli";
    repo = "remote";
    rev = "refs/tags/v${version}";
    hash = "sha256-xaxkN6XukV9HiLYehwVTBZB8bUyjgpfg+pPfAGrOkgo=";
```
