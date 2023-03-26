From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Sun, 26 Mar 2023 05:25:10 +0000
Message-ID: <221109.c1483999764@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#issuecomment-1483999764
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to just put in my vote for a slow defactorizing of nixpkgs.

Edit: As someone forking NixOS, and working with state-of-the-art flake code being shared right now, it makes perfect sense to split out `lib` and something like `evalSystemConfiguration`.
