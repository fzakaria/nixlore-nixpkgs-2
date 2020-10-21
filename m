From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Wed, 21 Oct 2020 09:48:23 +0000
Message-ID: <101218.c713449357@nixpkgs.nixlore.dev>
In-Reply-To: <101218@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#issuecomment-713449357
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally I agree with this approach - I'd personally prefer calling the library variant `libunbound`, and `unbound-systemd` `unbound` (like we do with `[lib]pulseaudio`).
>
> However, the test currently fails:
>
> ```
> resolver: must succeed: drill  -t AAAA example.com @localhost
> resolver # Error: error sending query: General LDNS error
> resolver: output:
> error:
> Traceback (most recent call last):
>   File "/nix/store/isl6j0894s1kyp4l9y6wjpnmfdc1f7n5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 901, in run_tests
>     exec(tests, globals())
>   File "<string>", line 1, in <module>
>   File "<string>", line 31, in <module>
>   File "<string>", line 17, in test
>   File "/nix/store/isl6j0894s1kyp4l9y6wjpnmfdc1f7n5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 423, in succeed
>     raise Exception(
> Exception: command `drill  -t AAAA example.com @localhost` failed (exit code 1)
> cleaning up
> ```
Yes, it is a WIP and I just headed to bed after pushing the latest revision.
