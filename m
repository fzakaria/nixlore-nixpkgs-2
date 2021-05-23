From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atop: Add defaultText to types.package options, Fix timing-related test failures.
Date: Sun, 23 May 2021 15:50:36 +0000
Message-ID: <123926.c846584039@nixpkgs.nixlore.dev>
In-Reply-To: <123926@nixpkgs.nixlore.dev>
References: <123926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123926#issuecomment-846584039
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rmcgibbo @7c6f434c The issue seemed to be in nixos-install-tools for x86_64-*darwin*. I don't think nixos-install-tools is supposed to be build on that platform. [mac output](https://logs.nix.ci/?attempt_id=2b879523-ed9a-412a-8e37-2bc004efc3d6&key=nixos%2Fnixpkgs.123926).
Additionally, the [aarch64 builder](https://logs.nix.ci/?attempt_id=f349a165-0eba-447c-ae05-45eec28c71f3&key=nixos%2Fnixpkgs.123926) seems to be missing.

I don't see any reason this is caused by this PR though.
