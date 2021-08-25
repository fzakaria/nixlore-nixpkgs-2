From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-desktop crashes on startup
Date: Wed, 25 Aug 2021 21:50:06 +0000
Message-ID: <127324.c905900258@nixpkgs.nixlore.dev>
In-Reply-To: <127324@nixpkgs.nixlore.dev>
References: <127324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127324#issuecomment-905900258
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nextcloud 3.3.1 (after an upgrade from 3.2.4) segfaulted again. Deleting `~/.cache/Nextcloud` helped but I don't think it should be necessary to manually delete cache after each update. Is this nixos-related or is it an upstream issue?
