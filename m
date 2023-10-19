From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Thu, 19 Oct 2023 19:53:48 +0000
Message-ID: <212930.c1771615515@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1771615515
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchFromBittorrent is, afaik, unique, but in principle it doesn't require incoming connections and since it won't seed much anyway, shrug. Actually not much would be changed even if we sandboxed FOD harder. To actually use torrents efficiently, probably want a local proxy that maintains seeding and serves http or something.
