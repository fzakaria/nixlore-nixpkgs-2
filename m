From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Mon, 25 Sep 2023 06:30:42 +0000
Message-ID: <254798.c1733001825@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1733001825
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we are not building koreader from source (see https://github.com/NixOS/nixpkgs/pull/230938#issuecomment-1646990844 for some efforts). Since the released upstream deb package has not fixed CVE-2023-4863 (https://github.com/koreader/koreader-base/pull/1656 fixed it, but it is not released yet), we have to wait a while for a new koreader release.
