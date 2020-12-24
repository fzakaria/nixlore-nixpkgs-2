From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:28:17 +0000
Message-ID: <107505.r558535461@nixpkgs.nixlore.dev>
In-Reply-To: <107505@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#pullrequestreview-558535461
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution. I have left some comments I hope that you will find helpful. If you need any clarification, etc... please don't hesitate to ask.

There are a few options to test this. You could use `build-vm`, include these modules into your current system using `overlays` and `imports`, build your system against this branch, etc... In addition to any of these ways a NixOS test would be **greatly** appreciated. See the `nixos/tests` folder for examples of NixOS tests. These tests give committers unfamiliar with the software greater confidence in merging updates to your packages in the future.
