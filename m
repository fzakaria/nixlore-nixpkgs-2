From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 15:08:43 +0000
Message-ID: <217058.c1436013287@nixpkgs.nixlore.dev>
In-Reply-To: <217058@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#issuecomment-1436013287
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! I think I've got MacPorts installed (for Emacs, maybe?), that's what causes `ifeq (${shell test -d /opt/local && echo Exists}, Exists)` to evaluate to `true` and later `ifneq (${shell test -d /opt/local/avr && echo Exists}, Exists)` to false.
