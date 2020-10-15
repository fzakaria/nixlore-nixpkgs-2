From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: 1.6.8 -> 1.6.12 (CVE-2020-14363, CVE-2020-14344)
Date: Thu, 15 Oct 2020 06:40:52 +0000
Message-ID: <99158.r509058580@nixpkgs.nixlore.dev>
In-Reply-To: <99158@nixpkgs.nixlore.dev>
References: <99158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99158#pullrequestreview-509058580
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds unlikely to break anything.  I glanced at the announcements and built many packages depending on it.  There are [no API/ABI changes](https://abi-laboratory.pro/?view=timeline&l=libx11).

I'm not sure what we should do about stable releases, though (the same or just patch CVEs or ...).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
