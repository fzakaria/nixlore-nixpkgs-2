From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.27.1 -> 1.31.1
Date: Sat, 25 Feb 2023 14:00:09 +0000
Message-ID: <214939.c1445126211@nixpkgs.nixlore.dev>
In-Reply-To: <214939@nixpkgs.nixlore.dev>
References: <214939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214939#issuecomment-1445126211
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed `firefox` support (on Linux, see discussion above) and support for `darwin` altogether in two commits.
If it turns out that playwright actually works on darwin with the upstream binaries, then I can easily delete the most recent commit [7c78304](https://github.com/NixOS/nixpkgs/pull/214939/commits/7c78304fc7b2864b5c85d88e7404ae72647f993b).

@SuperSandro2000 :point_up:
