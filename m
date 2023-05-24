From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gcc12: 12.2.0 -> 12.3.0
Date: Wed, 24 May 2023 22:29:09 +0000
Message-ID: <233321.r1442831707@nixpkgs.nixlore.dev>
In-Reply-To: <233321@nixpkgs.nixlore.dev>
References: <233321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233321#pullrequestreview-1442831707
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(My apologies, took me a while to get back form vacation).

`gcc-12.3.0` has an annoying regression of crashing on `ccache`. You might need to pull in upstream patch against `gcc12` mentioned in https://github.com/NixOS/nixpkgs/pull/232075#issuecomment-1548557323. If you don't get too it I can try as well in a few days.
