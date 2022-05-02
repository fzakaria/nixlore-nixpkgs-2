From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gitlab: Add additional test cases
Date: Mon, 02 May 2022 14:45:41 +0000
Message-ID: <167223.c1114984618@nixpkgs.nixlore.dev>
In-Reply-To: <167223@nixpkgs.nixlore.dev>
References: <167223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167223#issuecomment-1114984618
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail on hydra either way, since the disk image exceeds the maximum output size (see https://hydra.nixos.org/build/174962912, for example). It's definitely a good idea to keep an eye on the time it takes to run the tests, though - if they timeout on ofBorg or our machines, they're not very useful either.
