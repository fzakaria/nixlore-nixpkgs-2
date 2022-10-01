From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.33.0 -> 0.34.0
Date: Sat, 01 Oct 2022 07:13:39 +0000
Message-ID: <193341.c1264273813@nixpkgs.nixlore.dev>
In-Reply-To: <193341@nixpkgs.nixlore.dev>
References: <193341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193341#issuecomment-1264273813
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be an issue on darwin but I can reproduce it on nixos at current master. 

Switching to go 1.19 seems to fix it, can someone confirm? https://github.com/NixOS/nixpkgs/pull/193868
