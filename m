From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Sat, 07 Nov 2020 09:31:39 +0000
Message-ID: <102840.c723423232@nixpkgs.nixlore.dev>
In-Reply-To: <102840@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#issuecomment-723423232
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed after a rebase to fix merge conflicts. Ideally I think every usage of a pinned `libsForQt5..` should be accompanied with a comment. I counted 129 usages of `libsForQt514.callPackage` that come with no comment explaining them.
