From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] LASzip: fix dylib names for darwin and so on
Date: Sat, 05 Aug 2023 05:38:54 +0000
Message-ID: <246974.c1666398942@nixpkgs.nixlore.dev>
In-Reply-To: <246974@nixpkgs.nixlore.dev>
References: <246974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246974#issuecomment-1666398942
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking!

> Missing an include? Not choosing a modern enough c++ std?

`#include <limits>` seems to be missing, but I didn't get this error in Ubuntu.
I will check the c++ standard and if it does not solve this, I will apply the patch.
