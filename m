From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coturn: Support secrets file for configuring the static-auth-secret
Date: Sat, 03 Jul 2021 06:16:04 +0000
Message-ID: <129059.rc663324629@nixpkgs.nixlore.dev>
In-Reply-To: <129059.rc663324511@nixpkgs.nixlore.dev>
References: <129059@nixpkgs.nixlore.dev> <129059.rc663324511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129059#discussion_r663324629
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/coturn.nix b/nixos/tests/coturn.nix
> @@ -0,0 +1,29 @@
> +import ./make-test-python.nix ({ ... }: {
> +  name = "coturn";

Also this test should be linked in `nixos/tests/all-tests.nix`.
