From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Mon, 18 Sep 2023 10:21:30 +0000
Message-ID: <255802.c1723127062@nixpkgs.nixlore.dev>
In-Reply-To: <255802@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#issuecomment-1723127062
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks alright, but why the electron_25 = electron_24? I think it makes more sense to do something like `electron ? electron_24` as we seem to keep tinkering with the electron version.
