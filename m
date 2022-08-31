From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Wed, 31 Aug 2022 22:05:33 +0000
Message-ID: <189119.rc960062848@nixpkgs.nixlore.dev>
In-Reply-To: <189119.rc959906582@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.rc959906582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r960062848
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/alertmanager-executor/default.nix b/pkgs/servers/monitoring/alertmanager-executor/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {

What should they contain? Nixpkgs manual nor prometheus-am-executor README contain no clues.
