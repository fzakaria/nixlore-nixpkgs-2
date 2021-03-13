From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.30.1 -> 2.30.2 (CVE-2021-21300)
Date: Sat, 13 Mar 2021 10:48:00 +0000
Message-ID: <115597.c798140626@nixpkgs.nixlore.dev>
In-Reply-To: <115597@nixpkgs.nixlore.dev>
References: <115597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115597#issuecomment-798140626
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this?

@SuperSandro2000 Yes, it's already backported in #115600 (I mentioned it above but forgot to include [20.09] in the title to make it more clear).

> I wonder what is people workflow around what channels are you using to get latest security patched packages.

@d1egoaz That question's unfortunately off-topic here. The best place for such questions would probably be our Discourse (though IIRC this already came up a few times on GH and Discourse). A few very quick notes:

> I don't know how long it's going to take to get those patched packages into the channels available in https://search.nixos.org/packages 20.03, 20.09, and unstable.

https://status.nixos.org/

> I won't be able to keep track what are the open security vulnerabilities that I'm not getting on my nix channels.

https://github.com/flyingcircusio/vulnix could help

> How do you guys keep your system secure with nix/nixpks?

Nothing special, just trust your maintainers as on any distros, maintain unmaintained packages, and maybe watch some packages that are critical for your setup, etc.
