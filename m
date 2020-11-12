From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: init at 3.10a1
Date: Thu, 12 Nov 2020 23:37:48 +0000
Message-ID: <100384.c726408031@nixpkgs.nixlore.dev>
In-Reply-To: <100384@nixpkgs.nixlore.dev>
References: <100384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100384#issuecomment-726408031
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work on macOS: https://hydra.nixos.org/job/nixpkgs/trunk/python310.x86_64-darwin/all

Unfortunately if you try to install `python3` on macOS it tries to install this now, rather than `python3-3.9.0` which works.
