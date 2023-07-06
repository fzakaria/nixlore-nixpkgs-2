From: "jameswood" <jameswood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightburn: 1.2.01 -> 1.4.05
Date: Thu, 06 Jul 2023 04:05:03 +0000
Message-ID: <194779.c1622939958@nixpkgs.nixlore.dev>
In-Reply-To: <194779@nixpkgs.nixlore.dev>
References: <194779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194779#issuecomment-1622939958
X-GitHub-Login: jameswood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arch added a `lightburn.sh` script which contains
> `/usr/share/lightburn/AppRun`

Arch don't appear to be stripping out the vendor-provided libs/plugins &mdash; which seems to me (?) to be where the trouble is. See: https://github.com/NixOS/nixpkgs/issues/229515
