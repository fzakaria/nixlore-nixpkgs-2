From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brewtarget: 2.3.1 -> 3.0.6
Date: Mon, 17 Apr 2023 12:48:33 +0000
Message-ID: <217648.r1387954157@nixpkgs.nixlore.dev>
In-Reply-To: <217648@nixpkgs.nixlore.dev>
References: <217648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217648#pullrequestreview-1387954157
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@avnik Could you please also replace Qt's `mkDerivation` with `stdenv.mkDerivation` to fix
https://github.com/NixOS/nixpkgs/issues/180841
For that to work `wrapQtAppsHook` will be needed.

If you can, please also update it to 3.0.7 which has already been released in the meantime:
https://github.com/Brewtarget/brewtarget/releases/tag/v3.0.7
