From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.more-itertools: 8.8.0 -> 8.10.0
Date: Sat, 02 Oct 2021 12:40:22 +0000
Message-ID: <140061.c932745730@nixpkgs.nixlore.dev>
In-Reply-To: <140061@nixpkgs.nixlore.dev>
References: <140061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140061#issuecomment-932745730
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling that the cause for the rebuild explosion is purely down to it being a `pytest` dependency, and for me all combinations of python 3.8/3.9 `pytest_4`/`pytest_5`/`pytest_6` build (on a cherry-pick back to master`) on macos 10.15 and nixos x86_64.
