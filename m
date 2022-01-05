From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.attrs: merge non-conflicting values only
Date: Wed, 05 Jan 2022 22:47:54 +0000
Message-ID: <153588.c1006138002@nixpkgs.nixlore.dev>
In-Reply-To: <153588@nixpkgs.nixlore.dev>
References: <153588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153588#issuecomment-1006138002
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense, yeah. I propose then to replace all usage of `attrs` in NixOS with `attrsOf anything` to safely merge conflicting values (I was actually bitten by this in production, and IMHO noone expects current behaviour), and add a deprecation warning. What do you think?
