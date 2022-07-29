From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/doc: generate consistent docbook ids
Date: Fri, 29 Jul 2022 08:55:48 +0000
Message-ID: <183422.c1199038411@nixpkgs.nixlore.dev>
In-Reply-To: <183422@nixpkgs.nixlore.dev>
References: <183422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183422#issuecomment-1199038411
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! Before the id for "Part I. Using Nixpkgs" would be different each time the docs are generated, for example `idm140737322601728`. After it is a more stable `id-1.3`.

For the 'concat strings' example, before it would be `idm140737321761392`, afterwards  `id-1.3.5.3.5.2.4`.

The consistent id's are still not *great*: they're usable for internal links but not really for external ones, since they likely change whenever the ToC numbering changes. Nonetheless I think it is nice to get rid of the random ids, making it easier to compare different versions of the generated docs.
