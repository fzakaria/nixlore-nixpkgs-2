From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 01 Feb 2021 22:13:48 +0000
Message-ID: <100655.c771196042@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771196042
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i ended up trying to build with your nixpkgs and it's still building a lot of things. i wonder if the closure was too large and some of the paths were garbage collected in cachix; my system closure is 17.7GB. @LuigiPiucco can you try pushing the `steam` closure? that will contain many of the important packages, and be smaller than the 10GB free limit.
