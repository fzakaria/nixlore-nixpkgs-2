From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Wed, 27 Jul 2022 14:26:42 +0000
Message-ID: <182953.c1196832887@nixpkgs.nixlore.dev>
In-Reply-To: <182953@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#issuecomment-1196832887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, what if the original derivation switches the fetchers.  We commonly use many: fetchurl, fetchFromGitHub, fetchPypi... so after switching your override won't make really sense anymore.  Overall I couldn't find motivation why to use `.src.override`, but perhaps you do so that would be nice to hear in this thread.
