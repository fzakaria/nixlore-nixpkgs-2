From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/coredump: fix kernel.core_pattern truncation
Date: Mon, 30 Jan 2023 20:40:09 +0000
Message-ID: <213445.c1409302860@nixpkgs.nixlore.dev>
In-Reply-To: <213445@nixpkgs.nixlore.dev>
References: <213445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213445#issuecomment-1409302860
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR at https://github.com/systemd/systemd/issues/26261 - it would be nice if systemd would show a warning if sysctl.conf contains something that'll get truncated.
