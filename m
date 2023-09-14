From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 12:50:35 +0000
Message-ID: <255086.c1719392744@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#issuecomment-1719392744
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the approach is really good. I've been discussing with some people that the systemPackages should be an overridable attrset but never acted on it, so I'm happy that someone else picked it up.

 The attrset way of declaring a package is a little verbose, but I'd assume that most people are just using the list way, so its fine.
