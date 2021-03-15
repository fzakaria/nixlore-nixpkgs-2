From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] imagemagick: 6.9.11-60 -> 6.9.12-3
Date: Mon, 15 Mar 2021 12:05:25 +0000
Message-ID: <116363.c799366574@nixpkgs.nixlore.dev>
In-Reply-To: <116363@nixpkgs.nixlore.dev>
References: <116363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116363#issuecomment-799366574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal: make one commit renaming `default.nix` to `6.x.nix`. Then cherry-pick 7ac6fbfe5ae083da2020b8438ffc4e71c044ae15, 3210e91, and c528ddd. That will ease future backports.
