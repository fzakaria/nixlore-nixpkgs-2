From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Wed, 29 Dec 2021 00:09:27 +0000
Message-ID: <120322.c1002330733@nixpkgs.nixlore.dev>
In-Reply-To: <120322@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#issuecomment-1002330733
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and works for me.

Looks like the `preFixup` can be deleted, the linked bug was fixed in https://github.com/NixOS/nixpkgs/pull/76283.

EDIT: Removing the `preFixup` doesn't work, the resulting bin file is missing the various `export QT_` variables, so it fails to start. Only suggestion then would be removing the link to that conversation as it seems the cause isn't that particular bug.
