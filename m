From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: 0.5.1 -> 1.1.1
Date: Sat, 25 Dec 2021 14:34:42 +0000
Message-ID: <152092.c1001025725@nixpkgs.nixlore.dev>
In-Reply-To: <152092@nixpkgs.nixlore.dev>
References: <152092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152092#issuecomment-1001025725
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also ried to update, but ran into https://github.com/sfztools/sfizz/issues/505#issuecomment-988868693.
This PR has the same issue: when zenity is not in the path, the plugin isn't able to call it, even with the patching.
