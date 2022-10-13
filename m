From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Thu, 13 Oct 2022 18:23:46 +0000
Message-ID: <195197.c1278008568@nixpkgs.nixlore.dev>
In-Reply-To: <195197@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#issuecomment-1278008568
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohhh yes I was conflating it with `DYLD_LIBRARY_PATH` where the macos equivalent is indeed just prepending `DY`.

Feels a little wrong to be deliberately allowing an impurity to creep in.
