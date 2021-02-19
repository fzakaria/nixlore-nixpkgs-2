From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgithub: support for sparse checkouts
Date: Fri, 19 Feb 2021 15:07:33 +0000
Message-ID: <113689.c782132854@nixpkgs.nixlore.dev>
In-Reply-To: <113689@nixpkgs.nixlore.dev>
References: <113689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113689#issuecomment-782132854
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is good but it still fetches all the commits. The svn method is substantially faster than this one. Also, with the --depth=1 option, git will still fetch the root files, while this shouldn't be a problem with most repos, it's still unwanted fetches.
