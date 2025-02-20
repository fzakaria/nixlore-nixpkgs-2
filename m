From: "ivanbakel" <ivanbakel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Allow `preStart` definitions
Date: Thu, 20 Feb 2025 10:47:04 +0000
Message-ID: <222763.c2671127364@nixpkgs.nixlore.dev>
In-Reply-To: <222763@nixpkgs.nixlore.dev>
References: <222763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222763#issuecomment-2671127364
X-GitHub-Login: ivanbakel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been a while since I used the configuration that required this change, and I no longer have access to it, so I can't test that hypothesis.

This is not the only PR from this period to make a change to allow for using the `preStart` hook - [here is another](https://github.com/NixOS/nixpkgs/pull/215407). Are you perhaps thinking of [these changes](https://github.com/NixOS/nixpkgs/pull/109976), which only merge `ExecStartPre` definitions that are list values? As far as I remember, `mkBefore` is critical here for both allowing merging and correctly ordering the hook script.
