From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: add better support for meson cross compiling
Date: Fri, 14 Jul 2023 12:42:58 +0000
Message-ID: <243436.c1635809891@nixpkgs.nixlore.dev>
In-Reply-To: <243436@nixpkgs.nixlore.dev>
References: <243436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243436#issuecomment-1635809891
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DPDK seems to be inconsistent in its handling of the platform argument. I'll try to fix it upstream for future versions and close this PR. The platform argument can be set in the cross-file and in the meson flags. It seems the override in meson flags does not override the cross property in every place. May I don't understand this correctly, but it seems to be a bug at the first look.
