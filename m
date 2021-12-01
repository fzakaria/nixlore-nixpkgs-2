From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Wed, 01 Dec 2021 04:49:29 +0000
Message-ID: <107938.c983285969@nixpkgs.nixlore.dev>
In-Reply-To: <107938@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#issuecomment-983285969
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @dotlambda or @SuperSandro2000, I just rebased this on the latest `nixos-unstable`. Could we please merge it? :pray:

Also in related borgbackup news, I have recently been using the `borgbackup create --patterns-from=patterns.lst` option, which seems like a much more sane way of specifying files to backup. I could add an option to the nixos module for this - if someone is willing to merge it.
