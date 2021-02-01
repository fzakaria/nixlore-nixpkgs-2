From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Mon, 01 Feb 2021 15:24:01 +0000
Message-ID: <111570.c770937108@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-770937108
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 Perhaps there should be one more level in the config:

`services.phpfpm.pools.${app}` -> `services.phpfpm.masters.${masterName}.pools.${app}`.
I'm happy to do the work that's necessary to make this happen.

CC @aanderse
