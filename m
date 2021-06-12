From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound config emitted with wrong order of keys
Date: Sat, 12 Jun 2021 10:10:13 +0000
Message-ID: <124780.c860032239@nixpkgs.nixlore.dev>
In-Reply-To: <124780@nixpkgs.nixlore.dev>
References: <124780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124780#issuecomment-860032239
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `forward-zone` is an entirely different clause than the `server` clause, according to `unbound.conf(5)`, and shouldn't be specified in it, contrary to what you suggested. As for running `unbound-checkconf` at build time, it has been discussed [here](https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-646015114) and in above comments.
