From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantheon.elementary-files: 4.5.0 -> 6.0.0
Date: Sat, 17 Jul 2021 13:08:06 +0000
Message-ID: <130368.c881896397@nixpkgs.nixlore.dev>
In-Reply-To: <130368@nixpkgs.nixlore.dev>
References: <130368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130368#issuecomment-881896397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we want that for Flatpak.

It would be also nice if we could use it for non-Flatpak apps but that would require us to add the GTK module (or patch GTK to use the portal even when `GTK_USE_PORTAL` is not set).
