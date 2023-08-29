From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-check-by-name: Remove case-sensitive duplicate path from tree
Date: Tue, 29 Aug 2023 22:37:00 +0000
Message-ID: <252210.c1698233214@nixpkgs.nixlore.dev>
In-Reply-To: <252210@nixpkgs.nixlore.dev>
References: <252210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252210#issuecomment-1698233214
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on Darwin is super weird, it complains about a file that's not even there anymore..

I'll just go ahead and merge this in order to unblock the channel, we can verify that darwin builds later
