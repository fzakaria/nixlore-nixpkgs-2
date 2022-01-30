From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] perlPackages.ImageExifTool: 12.29 -> 12.39
Date: Sun, 30 Jan 2022 09:11:12 +0000
Message-ID: <157323.c1025101391@nixpkgs.nixlore.dev>
In-Reply-To: <157323@nixpkgs.nixlore.dev>
References: <157323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157323#issuecomment-1025101391
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm the failure. I tried with `mat2` 0.12.3 and it works fine.

This issue seems to have been already been fixed uptream https://0xacab.org/jvoisin/mat2/-/commit/cd2b9af902a8afebbb3a16b8892b087d928fa9c8

Maybe the easiest way for us is to backport #155170, the changelog looks fine for a backport https://0xacab.org/jvoisin/mat2/-/blob/0.12.3/CHANGELOG.md#user-content-0123-2022-01-06
