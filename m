From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas fails with build when using withPAM=false
Date: Tue, 01 Nov 2022 15:32:10 +0000
Message-ID: <198993.c1298710590@nixpkgs.nixlore.dev>
In-Reply-To: <198993@nixpkgs.nixlore.dev>
References: <198993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198993#issuecomment-1298710590
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report; this likely arose due to https://github.com/NixOS/nixpkgs/pull/181764.

Fixed in https://github.com/NixOS/nixpkgs/pull/198997.
