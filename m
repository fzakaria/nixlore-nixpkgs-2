From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Mon, 15 Mar 2021 23:37:44 +0000
Message-ID: <116302.c799832492@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#issuecomment-799832492
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Please split up your updates into individual commits, i. e. the `extlib` update shouldn't be squashed together with the haxe update
* The extlib breaks quite a few things, see #110374 for a discussion of the problems. Not sure if the situation has changed and we can update extlib without breaking stuff.
