From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sun, 23 Jan 2022 21:16:11 +0000
Message-ID: <151919.c1019569150@nixpkgs.nixlore.dev>
In-Reply-To: <151919@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#issuecomment-1019569150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not willing to make stylistic changes not documented in [nixos.org/manual/nixpkgs/stable/#chap-conventions](https://nixos.org/manual/nixpkgs/stable/#chap-conventions) or implemented by an autoformatting tool. Any further material suggestions are welcome :)

That is the stable doc. For contributions we use the unstable doc because we never backport changes to the docs.

Also if you take a look at the lower examples in https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md you will notice that they all have some spacing between the inputs and attributes like your second package has, not the first one. Other than that please squash the commits together to one per package then we can merge.
