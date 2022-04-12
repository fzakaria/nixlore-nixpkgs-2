From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.4.0 -> 2022.4.1 + fix tests for linux
Date: Tue, 12 Apr 2022 19:18:05 +0000
Message-ID: <167419.c1097120595@nixpkgs.nixlore.dev>
In-Reply-To: <167419@nixpkgs.nixlore.dev>
References: <167419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167419#issuecomment-1097120595
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code changes lgtm, but I'm on darwin so I can't test them. Looks like ofborg may be failing on `x86_64-linux` though https://logs.nix.ci/?key=nixos/nixpkgs.167419&attempt_id=4423dd5c-2407-4d57-bc1f-dab63e93ff05 I think it is a networking related test and so could probably be skipped.

I'll leave it to the others to give a formal approval of this PR.
