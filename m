From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix darwin build
Date: Tue, 18 Jan 2022 12:24:58 +0000
Message-ID: <153412.c1015361313@nixpkgs.nixlore.dev>
In-Reply-To: <153412@nixpkgs.nixlore.dev>
References: <153412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153412#issuecomment-1015361313
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` does some preprocessing on the patch, so it's not the same as a plain `fetchurl`
