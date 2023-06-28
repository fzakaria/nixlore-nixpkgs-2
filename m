From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: fix read-only file system errors
Date: Wed, 28 Jun 2023 20:54:24 +0000
Message-ID: <237224.c1612091985@nixpkgs.nixlore.dev>
In-Reply-To: <237224@nixpkgs.nixlore.dev>
References: <237224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237224#issuecomment-1612091985
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mautrix-telegram is supposed to continue working without issue even if the
configuration files cannot be rewritten.

If this failure shows as an error in the logs, it would be preferable to
reclassify this as a warning upstream.
