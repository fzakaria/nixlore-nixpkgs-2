From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 13:05:23 +0000
Message-ID: <113661.c859567880@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859567880
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not intend to remove the use of `switch` from the code in `coqPackages`. As one of the people editing/reviewing `coqPackages` probably the most these days, I could not live without it anymore, I find it way easier to write, read and maintain, so that I can see potential problems in a single look. I think the question here is more about making it available more broadly or not. I sincerley hoped this would be the case, since for me it was akin to making fixpoints by hand vs using combinators, but I can also understand the potential drawbacks in endorsing it. Could I suggest opening some sort of staging area for functions like this which still need some more insight wrt their general adoption?
