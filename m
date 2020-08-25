From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: use pythons logging module
Date: Tue, 25 Aug 2020 10:24:22 +0000
Message-ID: <96254.c679940626@nixpkgs.nixlore.dev>
In-Reply-To: <96254@nixpkgs.nixlore.dev>
References: <96254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96254#issuecomment-679940626
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, as-is this will break a few tests which were depending on log functions:

![2020-08-25-222342_838x934_scrot](https://user-images.githubusercontent.com/691552/91163446-b08a1d80-e721-11ea-965b-769312d30be9.png)
