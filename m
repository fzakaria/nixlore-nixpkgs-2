From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python38Packages.importlib-metadata: return null
Date: Wed, 21 Oct 2020 04:03:43 +0000
Message-ID: <100017.c713285122@nixpkgs.nixlore.dev>
In-Reply-To: <100017@nixpkgs.nixlore.dev>
References: <100017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100017#issuecomment-713285122
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is there's an import mismatch "importlib.metadata" vs "importlib_metada" (backport)

The saving is only ~280K, but it would still be nice to get rid of it.
