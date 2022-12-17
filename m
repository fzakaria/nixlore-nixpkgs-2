From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-language-nodejs: init at 3.49.0
Date: Sat, 17 Dec 2022 07:56:18 +0000
Message-ID: <206433.c1356110000@nixpkgs.nixlore.dev>
In-Reply-To: <206433@nixpkgs.nixlore.dev>
References: <206433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206433#issuecomment-1356110000
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> duplicate of #202462 ?

Oh. Indeed it is. Looks like I unintentionally came up with an almost identical implementation to the other competing PR.

The only difference being that I omitted `checkInputs` since I couldn't figure out from the documentation what effect it will actually have.

I'm fine with the other PR being merged since it's been open for a while now. Then I can drop this one.
