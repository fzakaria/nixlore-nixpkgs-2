From: "aisamu" <aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package npm separately, or allow override in nodejs packages
Date: Fri, 25 Feb 2022 17:33:59 +0000
Message-ID: <129632.c1051053640@nixpkgs.nixlore.dev>
In-Reply-To: <129632@nixpkgs.nixlore.dev>
References: <129632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129632#issuecomment-1051053640
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into a similar issue! 
The quick "fix" was to add `nodePackages.npm` explicitly (and _before_ node), but suspect this might have other implications/have limited applicability.
