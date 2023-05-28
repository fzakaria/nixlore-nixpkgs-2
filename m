From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ndn: init at 0.3-3
Date: Sun, 28 May 2023 08:46:12 +0000
Message-ID: <234582.rc1208444385@nixpkgs.nixlore.dev>
In-Reply-To: <234582@nixpkgs.nixlore.dev>
References: <234582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234582#discussion_r1208444385
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pysim/default.nix b/pkgs/tools/networking/pysim/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = " pysim";
> +  version = "unstable-2023-05-27";
> +
> +  src = fetchFromGitHub {
> +    owner = "osmocom";
> +    repo = pname;

```suggestion
    repo = "pysim";
```
