From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Thu, 29 Sep 2022 12:07:45 +0000
Message-ID: <191532.c1262184954@nixpkgs.nixlore.dev>
In-Reply-To: <191532@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#issuecomment-1262184954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The frontend fails to build after rebasing onto master.

```
error: builder for '/nix/store/3whnarllgdzrvxhc3vy3ncwc9d78928y-tandoor-recipes-frontend-1.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > yarn config v1.22.19
       > success Set "yarn-offline-mirror" to "/nix/store/3bmkrplw2iryiqbidsjfahdis8y75ikh-offline".
       > Done in 0.02s.
       > /nix/store/nmyb21xfs4ckwimd0n06pjg4wiqnlk3m-yarn-1.22.19/bin/yarn
       > yarn install v1.22.19
       > [1/4] Resolving packages...
       > [2/4] Fetching packages...
       > error @achrinza/node-ipc@9.2.2: The engine "node" is incompatible with this module. Expected version "8 || 10 || 12 || 14 || 16 || 17". Got "18.9.1"
       > error Found incompatible module.
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       For full logs, run 'nix log /nix/store/3whnarllgdzrvxhc3vy3ncwc9d78928y-tandoor-recipes-frontend-1.4.1.drv'.
