From: "ksonj" <ksonj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [coursier] Provided Java environment is not being picked up
Date: Fri, 27 Nov 2020 10:59:46 +0000
Message-ID: <105126.c734777638@nixpkgs.nixlore.dev>
In-Reply-To: <105126@nixpkgs.nixlore.dev>
References: <105126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105126#issuecomment-734777638
X-GitHub-Login: ksonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're probably right. While the `--prefix`-approach at least allows to customize this, with the `--suffix`-approach you're probably out of luck if you DON'T want to use the JRE from the environment. So I think I'm closing this again, thanks!
