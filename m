From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost: Taming the boost / modularize libraries?
Date: Thu, 19 Dec 2024 18:32:15 +0000
Message-ID: <254792.c2555517682@nixpkgs.nixlore.dev>
In-Reply-To: <254792@nixpkgs.nixlore.dev>
References: <254792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254792#issuecomment-2555517682
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started working on this by splitting `boost_python` and `boost_numpy` into a separate derivation. I'll put it up for review once 1.86 is default and the remaining fixes for that are merged.
