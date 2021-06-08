From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix issues with GHC outside of stdenv on Darwin
Date: Tue, 08 Jun 2021 08:35:21 +0000
Message-ID: <125367.c856575088@nixpkgs.nixlore.dev>
In-Reply-To: <125367@nixpkgs.nixlore.dev>
References: <125367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125367#issuecomment-856575088
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay turns out, I fixed the issue on darwin indeed, the issue pasted above is with the rust writer. I got confused because the derivation names are generic in many cases, something I'll also go ahead and fix. See #126182.
