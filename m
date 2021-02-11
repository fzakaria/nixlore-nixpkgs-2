From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laminar: 0.8 -> 1.0
Date: Thu, 11 Feb 2021 02:24:59 +0000
Message-ID: <108334.c777166648@nixpkgs.nixlore.dev>
In-Reply-To: <108334@nixpkgs.nixlore.dev>
References: <108334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108334#issuecomment-777166648
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `.service` file is a simple text file that can do nothing without full sysadmin privileges. Yes, the `.service` file is needed by anyone who wants to run this as a `systemd` service... A separate output seems unnecessary.

@maralorn @andir are you good to merge this? Aside from `laminard version xx-unversioned started` text spitting out on startup it looks fine to me after doing some simple testing.
