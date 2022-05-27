From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: needs xdg-user-dirs
Date: Fri, 27 May 2022 03:18:49 +0000
Message-ID: <173599.c1139240306@nixpkgs.nixlore.dev>
In-Reply-To: <173599@nixpkgs.nixlore.dev>
References: <173599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173599#issuecomment-1139240306
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for changing it here, is that it *seems* to be standard pio functionality that just happens to only be exercised by esphome and not pio under at least my very limited use of pio directly. If anything else using pio was to exercise the same functionality in pio, that would fail too and hence I think it makes sense to fix it in one place (pio) rather than in each consumer.
