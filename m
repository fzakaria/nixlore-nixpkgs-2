From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Balena Etcher is broken
Date: Tue, 08 Feb 2022 21:32:40 +0000
Message-ID: <153537.c1033082483@nixpkgs.nixlore.dev>
In-Reply-To: <153537@nixpkgs.nixlore.dev>
References: <153537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153537#issuecomment-1033082483
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that Balena Etcher is not compatible with the version of Electron with which it was packaged on NixOS. The PR #158715 fixes this, but please be aware that it now depends on Electron 12, which is marked as End-Of-Life.
