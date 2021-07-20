From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bitarray: 2.2.1 -> 2.3.1
Date: Tue, 20 Jul 2021 23:09:21 +0000
Message-ID: <130858.c883763536@nixpkgs.nixlore.dev>
In-Reply-To: <130858@nixpkgs.nixlore.dev>
References: <130858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130858#issuecomment-883763536
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveals no new failures on macos 10.15.

On nixos x86_64, `homeassistant`'s test fail at

```
FAILED tests/components/august/test_lock.py::test_lock_update_via_pubnub[pyloop]
```
