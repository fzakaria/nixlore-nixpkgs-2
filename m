From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 13:01:33 +0000
Message-ID: <132407.rc680950823@nixpkgs.nixlore.dev>
In-Reply-To: <132407.patch.05d2e7954597@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev> <132407.patch.05d2e7954597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#discussion_r680950823
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autosuspend/default.nix b/pkgs/tools/misc/autosuspend/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  with python3.pkgs; buildPythonApplication rec {
> +    pname = "autosuspend";
> +    version = "3.1.3";
> +
> +    src = fetchFromGitHub {
> +      owner = "languitar";
> +      repo = "autosuspend";
> +      rev = "6adc8f812ebcaeae83d2b0725ca37d7b433b7f4a";

```suggestion
      rev = "v${version}";
```
