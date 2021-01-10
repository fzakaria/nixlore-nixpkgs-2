From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 5.1 -> 5.2
Date: Sun, 10 Jan 2021 12:01:06 +0000
Message-ID: <108912.c757464677@nixpkgs.nixlore.dev>
In-Reply-To: <108912@nixpkgs.nixlore.dev>
References: <108912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108912#issuecomment-757464677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #105641

That is for sh files which are often writte in sh. If we would add " to packages we would need to change all packages specifying any phase, pre or post.

Please revert this. $out has predictable name which cannot contain spaces.
