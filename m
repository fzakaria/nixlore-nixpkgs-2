From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: Support cmdline variable from netboot.xyz
Date: Thu, 23 Dec 2021 14:40:04 +0000
Message-ID: <150360.c1000347950@nixpkgs.nixlore.dev>
In-Reply-To: <150360@nixpkgs.nixlore.dev>
References: <150360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150360#issuecomment-1000347950
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Enzime [noted](https://github.com/NixOS/nixpkgs/pull/150360#discussion_r774385615):
> Although I'm not sure if I should default `cmdline` to `config.boot.kernelParams` if `cmdline` is not set, or if it should remain as it is now.

For clarity, it looks like currently `config.boot.kernelParams` just contains `loglevel=4` if that helps with decision making.

Maybe @antonym can quickly weigh in with a suggestion? I don't have a strong preference either way.
