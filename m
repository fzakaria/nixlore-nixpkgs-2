From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Wed, 14 Sep 2022 14:34:40 +0000
Message-ID: <190496.rc970897268@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.bf5ddca465f1@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.bf5ddca465f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r970897268
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/kthxbye.nix b/pkgs/servers/monitoring/prometheus/kthxbye.nix
> @@ -0,0 +1,39 @@
> +{ pkgs
> +, lib
> +, buildGo119Module
> +, fetchFromGitHub
> +, nixosTests
> +}:
> +
> +buildGo119Module rec {

```suggestion
buildGoModule rec {
```
