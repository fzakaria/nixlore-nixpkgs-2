From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.greeclimate: 0.12.5 -> 1.0.0
Date: Sun, 21 Nov 2021 22:52:06 +0000
Message-ID: <146833.c974912462@nixpkgs.nixlore.dev>
In-Reply-To: <146833@nixpkgs.nixlore.dev>
References: <146833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146833#issuecomment-974912462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For darwin, the solution could be a s simple as adding ` __darwinAllowLocalNetworking = true;` but as I don't have a darwin-based system available, it's pure speculation.

That's exactly what I tried in https://github.com/NixOS/nixpkgs/commit/7fbf256262001b9060e48098f8eb95d29bf278c0 but according to ofborg it didn't help.
