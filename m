From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Wed, 26 Oct 2022 19:48:46 +0000
Message-ID: <197613.rc1006122416@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1006122416
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/coder.nix b/nixos/tests/coder.nix
> @@ -0,0 +1,38 @@
> +import ./make-test-python.nix ({ pkgs, ... }: {
> +  name = "coder";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ shyim ];

```suggestion
    maintainers = [ shyim ghuntley ];
```
