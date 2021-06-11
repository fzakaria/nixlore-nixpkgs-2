From: "BigValen" <BigValen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound config emitted with wrong order of keys
Date: Fri, 11 Jun 2021 23:21:18 +0000
Message-ID: <124780.c859953988@nixpkgs.nixlore.dev>
In-Reply-To: <124780@nixpkgs.nixlore.dev>
References: <124780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124780#issuecomment-859953988
X-GitHub-Login: BigValen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into an issue where putting a 'forward-zone' before 'server' in settings upsets unbound.
