From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Sat, 15 Oct 2022 13:07:12 +0000
Message-ID: <195416.c1279742222@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1279742222
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to share what I've achieved in the meantime. You can have a look at it, comment on it and test it. I didn't test all permutations (menu systems, withgeoclue, withgpsd (can't properly test that either bc of lack of sensor), etc) yet, before i do that I'll need some sleep. When you test it, make sure you don't have an older version of mepo installed in your PATH, else the scripts from the previous version will override those from this package. (That's exactly what I don't like about the approach of including `$PATH` into the scripts.) Cheers!
