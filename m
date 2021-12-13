From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: fix mincore filtering
Date: Mon, 13 Dec 2021 18:28:07 +0000
Message-ID: <148695.c992751878@nixpkgs.nixlore.dev>
In-Reply-To: <148695@nixpkgs.nixlore.dev>
References: <148695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148695#issuecomment-992751878
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had opened https://github.com/NixOS/nixpkgs/issues/148009 to address this issue.
I'd vote for either removing `mincore` from nginx or adding it to all other services that use negative syscall filters.
To quote myself:
@ajs124, what's the reason for prohibiting mincore? nginx is the only NixOS service where this syscall is explicitly excluded.

cc @Izorkin
