From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] staging-next 2022-04-10
Date: Sun, 10 Apr 2022 13:40:48 +0000
Message-ID: <168140.c1094277401@nixpkgs.nixlore.dev>
In-Reply-To: <168140@nixpkgs.nixlore.dev>
References: <168140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168140#issuecomment-1094277401
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow chose the changes by hand, selecting all corresponding PRs with "security" label and then passing through all the merges in `master..staging` and picking some more.  You can suggest changes to that as well, though we surely don't want to slow this iteration down too much.

The powerdns commit got left in `staging-next` by accident; it was intended for the previous iteration but got merged too late.  It could come directly to `master` now, but... now I didn't have sufficient motivation to act on it.
