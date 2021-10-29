From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.4.1 -> 1.5.0
Date: Fri, 29 Oct 2021 18:58:34 +0000
Message-ID: <143606.c954977501@nixpkgs.nixlore.dev>
In-Reply-To: <143606@nixpkgs.nixlore.dev>
References: <143606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143606#issuecomment-954977501
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did confirm that resholve.tests (which uses bats) ran clean against this version in macOS. 

For posterity: this release looks really good. If you've considered bats before (or used it and stopped), I think it's worth a fresh look.

I've been net-happy with testing resholve via bats, but I've also had some frustrating debug sessions that were made harder by its idiosyncrasies. At least per the changelog, this release fixes or provides flags for negotiating most of those problems.
