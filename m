From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 01:25:55 +0000
Message-ID: <207061.c1360643440@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-1360643440
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking around some more, I stumbled across @fzakaria'a [nix-harden-needed](https://github.com/fzakaria/nix-harden-needed), which may be a better choice over Guix's solution (per the README, they want to integrate it into Nixpkgs).

(Farid: hi, figured I'd loop you in here, considering you have interest in this problem :)
