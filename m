From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Mon, 16 Jan 2023 22:54:09 +0000
Message-ID: <211151.r1250714727@nixpkgs.nixlore.dev>
In-Reply-To: <211151@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#pullrequestreview-1250714727
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I doubt we can really test for this behavior in the existing systemd-boot update test, right?

(Also: I think we should backport this. (Sure, it's technically a breaking change, but it would only be fixing something that was already broken.))

Reviewed-by: winterqt <winterqt@users.noreply.github.com>
