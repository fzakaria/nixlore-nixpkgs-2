From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element{-desktop,}: 1.10.7 -> 1.10.8
Date: Tue, 29 Mar 2022 16:05:15 +0000
Message-ID: <166274.c1082069084@nixpkgs.nixlore.dev>
In-Reply-To: <166274@nixpkgs.nixlore.dev>
References: <166274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166274#issuecomment-1082069084
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me ... though I have noticed that ```xdg_utils``` maybe should be added to the propagatedBuildInputs as element attempts to open links with xdg-open which fails silently if xdg-open is not present in PATH. This however is not related to this PR.
