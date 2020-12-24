From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Thu, 24 Dec 2020 23:03:14 +0000
Message-ID: <107067.c751127848@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-751127848
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh systemd changed some of their dependencies to become `dlopen()` at runtime, and apparently that codepath wasn't sufficiently tested: https://github.com/systemd/systemd/issues/18078

This is tracked in https://github.com/NixOS/nixpkgs/issues/107537.
