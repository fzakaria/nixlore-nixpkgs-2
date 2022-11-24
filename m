From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etcd: add package option
Date: Thu, 24 Nov 2022 08:23:00 +0000
Message-ID: <202611.c1326105355@nixpkgs.nixlore.dev>
In-Reply-To: <202611@nixpkgs.nixlore.dev>
References: <202611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202611#issuecomment-1326105355
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the reference to 3.5.

> so there isn't any benefit in adding a package option.

The benefit is being able to override the package the module is using.
(Which is useful for many unforeseen cases, like using some other etcd package.)
