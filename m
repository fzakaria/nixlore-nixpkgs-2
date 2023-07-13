From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Thu, 13 Jul 2023 19:26:19 +0000
Message-ID: <242467.rc1262973821@nixpkgs.nixlore.dev>
In-Reply-To: <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1262973821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soft-serve.nix b/nixos/tests/soft-serve.nix
> @@ -0,0 +1,103 @@
> [...]
> +  sshPort = 23231;
> +  httpPort = 23232;
> +  statsPort = 23233;
> +  gitPort = 9418;
> +in
> +makeTest {
> +  name = "soft-serve";
> +  meta = with pkgs.lib.maintainers; {

```suggestion
  meta = with lib.maintainers; {
```
