From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc11
Date: Mon, 16 Jan 2023 02:41:10 +0000
Message-ID: <211007.c1383388993@nixpkgs.nixlore.dev>
In-Reply-To: <211007@nixpkgs.nixlore.dev>
References: <211007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211007#issuecomment-1383388993
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that `icu` and `dejagnu` both build at the commit before this one so upgrading to 11 definitely still breaks things.
