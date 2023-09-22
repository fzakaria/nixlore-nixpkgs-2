From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Fri, 22 Sep 2023 16:48:49 +0000
Message-ID: <245394.c1731734407@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1731734407
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a minor thingy: I use `nixpkgs-fmt` to format Nix code for Nixpkgs automatically, and it seems that neither `default.nix` nor `service.nix` follow the formatting standard enforced by the tool. Do you mind trying to reformat those files with the same tool? But this is just optional, don't stress too much about it.

Can happily do that. Both weren't formatted before, so this results in a rather big churn, as most parts of these files get re-written. So I think as a separate PR would be better?
I can immediately send one as soon as this gets merged.
