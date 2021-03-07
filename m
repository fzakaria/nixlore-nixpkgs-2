From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @electron-forge/cli: init at 6.0.0-beta.54
Date: Sun, 07 Mar 2021 01:29:31 +0000
Message-ID: <115230.c792146543@nixpkgs.nixlore.dev>
In-Reply-To: <115230@nixpkgs.nixlore.dev>
References: <115230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115230#issuecomment-792146543
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posted an upstream issue here: https://github.com/electron-userland/electron-forge/issues/2190

I think an upstream fix will eventually fix the whole problem and then there will be no problems using `electron-forge` in Nixpkgs.

Also in the future, I think `electron-packager` and `electron-rebuild` should also be packaged in Nixpkgs as well but so far it is not needed.

Furthermore the `@electron-forge/maker-*` dependencies don't need to be packaged in Nix yet, `electron-forge` here will make use of it by checking `package.json` in the `devDependencies`... but in the future these might be packaged in Nix as well, but we will need a more sophisticated electron ecosystem in nixpkgs to do this...
