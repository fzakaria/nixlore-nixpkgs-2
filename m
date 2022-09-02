From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Fri, 02 Sep 2022 21:26:51 +0000
Message-ID: <187713.c1235909951@nixpkgs.nixlore.dev>
In-Reply-To: <187713@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#issuecomment-1235909951
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thank you very much @azahi ! It seemed odd to me that gzdoom would have a hard dependency on kdialog.

I vote for leveraging that cross-desktop capability of gzdoom. How do you suggest we could expose the required environment to it? (I am not that comfortable writing derivations yet)
