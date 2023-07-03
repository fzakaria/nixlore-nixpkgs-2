From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kde-frameworks: 5.96 -> 5.97
Date: Mon, 03 Jul 2023 08:40:48 +0000
Message-ID: <186605.c1617638503@nixpkgs.nixlore.dev>
In-Reply-To: <186605@nixpkgs.nixlore.dev>
References: <186605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186605#issuecomment-1617638503
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, apps can see it now, but it looks like it doesn't work with automatic wallet unlocking via pam, at least I get the error `DBus error zbus error org.freedesktop.Secret.Error.IsLocked: Collection /org/freedesktop/secrets/collection/kdewallet is locked` while in kwallet manager it's open.
