From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/postgresql: correct manual
Date: Fri, 18 Feb 2022 06:52:51 +0000
Message-ID: <160380.c1044016463@nixpkgs.nixlore.dev>
In-Reply-To: <160380@nixpkgs.nixlore.dev>
References: <160380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160380#issuecomment-1044016463
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It only upgrades if you change stateVersion, which people shouldn't be doing anyways without knowing exactly what the impacts will be.

Sure thats theoretically true, but its incredibly easy to miss specific details in the release notes. Theres a reason modules both add release notes and add warnings when they make a major change. There should be more of a warning before postgres gets upgraded. Or(like whats happening right now) users should be encouraged to specifically control the postgres version, so they have to intentionally update postgres.
