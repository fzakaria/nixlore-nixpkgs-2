From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Sat, 10 Sep 2022 23:45:19 +0000
Message-ID: <189269.rc967716180@nixpkgs.nixlore.dev>
In-Reply-To: <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r967716180
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ntfy-sh.nix b/nixos/tests/ntfy-sh.nix
> @@ -0,0 +1,21 @@
> +import ./make-test-python.nix {

Please add this test in the test list (where `handleTests` are).
