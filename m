From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: fix build
Date: Tue, 04 Jan 2022 23:18:21 +0000
Message-ID: <153520.c1005243246@nixpkgs.nixlore.dev>
In-Reply-To: <153520@nixpkgs.nixlore.dev>
References: <153520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153520#issuecomment-1005243246
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally would really prefer patching out the broken tests instead as I think this is important software where data corruption would be really fatal and tests can give you a bit of confidence in that.
