From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 20.4.1 -> 20.5.1
Date: Sat, 03 Apr 2021 15:08:51 +0000
Message-ID: <116190.c812878031@nixpkgs.nixlore.dev>
In-Reply-To: <116190@nixpkgs.nixlore.dev>
References: <116190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116190#issuecomment-812878031
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the soundkonverter build failure is caused by `aacgain` failing to build.

**edit**: the source repo used in the current nix expression is still available, my mistake.

So the question is whether @robbinch wants to have a look in either fixing aacgain-1.9 or have a look at an updated fork https://github.com/dgilman/aacgain
