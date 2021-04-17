From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: fosspay
Date: Sat, 17 Apr 2021 21:23:09 +0000
Message-ID: <119290.c821889618@nixpkgs.nixlore.dev>
In-Reply-To: <119290@nixpkgs.nixlore.dev>
References: <119290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119290#issuecomment-821889618
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am hacking on a module for this and I'm not sure how should I resolve the configuration of the service, as it's dependent on the database. For now I added `service.fosspay.config` where you can add content of `config.ini`, but in this file there is `connection-string` with db details. The one reasonable solution is to add option like `service.fosspay.dbUser` and `dbName` and so on, but that seams like a lot to code and I don't want to unnecessarily enlarge codebase. This is my first (public) module so I'm not sure how should I resolve this.
