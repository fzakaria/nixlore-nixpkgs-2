From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Mon, 05 Apr 2021 02:56:21 +0000
Message-ID: <118411.rc606895667@nixpkgs.nixlore.dev>
In-Reply-To: <118411.rc606675755@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev> <118411.rc606675755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#discussion_r606895667
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpufetch/default.nix b/pkgs/tools/misc/cpufetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner  = "Dr-Noob";
> +    repo   = "cpufetch";
> +    rev    = "v${version}";
> +    sha256 = "1gncgkhqd8bnz254qa30yyl10qm28dwx6aif0dwrj38z5ql40ck9";
> +  };
> +
> +  installPhase = ''
> +    mkdir "$out"

there seem to be no files

```
[nix-shell:~/.cache/nixpkgs-review/pr-118411]$ cpufetch
cpufetch: command not found

[nix-shell:~/.cache/nixpkgs-review/pr-118411]$ ll ./results/cpufetch/
total 0
```
