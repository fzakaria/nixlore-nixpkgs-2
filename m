From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Fri, 25 Sep 2020 16:36:32 +0000
Message-ID: <97051.c699030337@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-699030337
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given you apparently need dbus to build systemd

@flokli 
Looking at the systemd source code, the `libdbus` dependency is optional and _only_ used in the test suite. Given that we don't build the test-suite it seems we can just remove the dependency completely.
