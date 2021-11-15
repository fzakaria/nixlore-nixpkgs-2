From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.14 -> 5.15.5
Date: Mon, 15 Nov 2021 22:26:53 +0000
Message-ID: <146120.c969381306@nixpkgs.nixlore.dev>
In-Reply-To: <146120@nixpkgs.nixlore.dev>
References: <146120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146120#issuecomment-969381306
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for `5.15` I discovered one breakage in `audit`. Proposed fix to pull upstream patch: https://github.com/NixOS/nixpkgs/pull/144077
