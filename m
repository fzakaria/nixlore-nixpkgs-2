From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NOT A NIXPKGS BUG nor the cause of any failure stdenv: `pop_var_context: head of shell_variables not a function context`
Date: Wed, 15 Feb 2023 15:55:17 +0000
Message-ID: <214822.c1431592290@nixpkgs.nixlore.dev>
In-Reply-To: <214822@nixpkgs.nixlore.dev>
References: <214822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214822#issuecomment-1431592290
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this when trying to build Bottles. In case anyone finds this issue and is trying to track down a potential source of it. There is a [PR](https://github.com/NixOS/nixpkgs/pull/216343) with a workout around for Bottles that is merged and [on its way](https://nixpk.gs/pr-tracker.html?pr=216343) to nixos-unstable.
