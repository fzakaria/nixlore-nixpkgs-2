From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: explicitly enable RAS
Date: Wed, 25 Nov 2020 13:02:50 +0000
Message-ID: <104760.c733693466@nixpkgs.nixlore.dev>
In-Reply-To: <104760@nixpkgs.nixlore.dev>
References: <104760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104760#issuecomment-733693466
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems it can't be modularised if EDAC_GHES is enabled.

Looking at some other distros:
* Debian explicitly enables EDAC, but leaves EDAC_GHES unset.
* Arch, Fedora, and OpenSUSE enable both.

Edit: That's for x86_64, it changes a bit with other architectures: E.g. For Fedora on armv7hl ACPI_APEI_GHES is no longer set, and on OpenSUSE *_GHES is left out entirely.
