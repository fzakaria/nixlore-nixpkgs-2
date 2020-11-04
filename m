From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Wed, 04 Nov 2020 08:13:29 +0000
Message-ID: <102559.r523117904@nixpkgs.nixlore.dev>
In-Reply-To: <102559@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#pullrequestreview-523117904
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On top of the 2 comments I have left inline, I do not like that the config from the module system are used like this, I think instead the module system should use `override`/`overrideAttrs` to apply patches and changes.

Though in the chat I was told that this PR is based on prior art with other "suckless" software packages.

As this review is solely based on personal opinion and reading the diff/referred files and not actually running any builds that would verify buildability or functionality of these changes, this is posted as "comment"
