From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olaris-server: init at 0.4.0
Date: Sat, 03 Dec 2022 01:04:49 +0000
Message-ID: <203710.rc1038654707@nixpkgs.nixlore.dev>
In-Reply-To: <203710.patch.370593baf8cc@nixpkgs.nixlore.dev>
References: <203710@nixpkgs.nixlore.dev> <203710.patch.370593baf8cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203710#discussion_r1038654707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/olaris/default.nix b/pkgs/servers/olaris/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installShellCompletion --cmd olaris-server \
> +      --bash <($out/bin/olaris-server completion bash) \
> +      --fish <($out/bin/olaris-server completion fish) \
> +      --zsh <($out/bin/olaris-server completion zsh)
> +  '';
> +
> +
> +  meta = with lib; {

```suggestion
  '';

  meta = with lib; {
```
