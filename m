From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Mon, 14 Nov 2022 11:23:31 +0000
Message-ID: <200757.rc1021379613@nixpkgs.nixlore.dev>
In-Reply-To: <200757@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1021379613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/make-test-hardware.nix b/nixos/tests/make-test-hardware.nix
> @@ -0,0 +1,78 @@
> +/* Create tests that run in the nix sandbox but get access to the host hardware

I actually would rename this to `make-impure-test.nix` since there might be other use cases not related to hardware that might be covered by this. I could imagine to have a sandbox-relaxed flag in the future to allow network access.
