From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.3 -> 0.4
Date: Thu, 10 Sep 2020 22:10:09 +0000
Message-ID: <97711.c690758642@nixpkgs.nixlore.dev>
In-Reply-To: <97711@nixpkgs.nixlore.dev>
References: <97711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97711#issuecomment-690758642
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No git version information because nix removes `.git` I guess?

correct, there's a "lib.cleanSource" function which will run on most fetchers and remove potential sources of impurity (.git isn't stable)
