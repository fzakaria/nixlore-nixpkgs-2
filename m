From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: default to qt514
Date: Wed, 16 Sep 2020 19:02:57 +0000
Message-ID: <98115.c693600624@nixpkgs.nixlore.dev>
In-Reply-To: <98115@nixpkgs.nixlore.dev>
References: <98115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98115#issuecomment-693600624
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a4e50bb197f032ec447a13f56910ff035b32017f reverted the use of 5.15 everywhere. qt version can now be set per application by overriding `pkgs` c88f3adb1793cd3b007baff0292cf1fa8d0ab1e6. See qutebrowser as example 2daf5702c6d059976e203f2eab7ccb539dd9274d.
