From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] self: drop
Date: Wed, 27 Sep 2023 12:41:00 +0000
Message-ID: <257623.c1737319859@nixpkgs.nixlore.dev>
In-Reply-To: <257623@nixpkgs.nixlore.dev>
References: <257623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257623#issuecomment-1737319859
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not using it, but I guess there may be some users since both PRs and issues have been created in the last months at https://github.com/russellallen/self/. Maybe none of them are using Nix though. According to https://github.com/russellallen/self/issues/130#issuecomment-557931784 it is 32-bit only right now and would need work to change that.

Could the package just be renamed to`selflanguage` instead without creating an alias to address the shadowing issue?

I agree that it shouldn't be left as is. I'm not sure if removing it or renaming it would be better.
