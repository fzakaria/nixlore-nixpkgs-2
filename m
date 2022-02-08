From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/retroarch: add RetroArch as a desktop session
Date: Tue, 08 Feb 2022 19:59:15 +0000
Message-ID: <158178.c1033006931@nixpkgs.nixlore.dev>
In-Reply-To: <158178@nixpkgs.nixlore.dev>
References: <158178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158178#issuecomment-1033006931
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt a test is necessary for such a simple module, but I decided it doesn't hurt to have one anyways 😉 

```console
$ nix-build . -A nixosTests.retroarch
/nix/store/pg0i20h1g2xqxz9gpabp7kciwncf5idn-vm-test-run-retroarch
```
