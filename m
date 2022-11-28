From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27: switch to ActiveState's fork for Python 2
Date: Mon, 28 Nov 2022 14:29:35 +0000
Message-ID: <203428.c1329209710@nixpkgs.nixlore.dev>
In-Reply-To: <203428@nixpkgs.nixlore.dev>
References: <203428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203428#issuecomment-1329209710
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I remember some time ago reading that the Python foundation made a public position that they would send c&d to forks of python 2 that created new tags (like 2.7.18.5) nad didn't differentiate the name enough from python.

I wouldn't worry it too much right now, unless Python started to enforce it.

In the worst case, we can patch ActiveState to show `2.7.18` instead. If I remember correctly, it is a one file patch.
