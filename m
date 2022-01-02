From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost_6: init at 6.2.1, revert mattermost to 5.37.6
Date: Sun, 02 Jan 2022 14:25:32 +0000
Message-ID: <153141.c1003723990@nixpkgs.nixlore.dev>
In-Reply-To: <153141@nixpkgs.nixlore.dev>
References: <153141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153141#issuecomment-1003723990
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding building the webapp. At the moment there is an initiative to improve the js ecosystem with something called dream2nix. Mattermost is one of the project that is aimed at being built. From my small experience trying to package it. They use the latest and greatest (nodejs 16, dependencies up to date, latest webpack). There are some weird behaviors between yarn and npm (different packages get installed depending on which package manager you use, it's relatively rare). On a positive note, I would imagine it's only a matter of time before they switch their build process to esbuild, it should make things much easier.  Just saying that if it proves a challenge, hopefully you don't burn out on trying to package the webapp.
