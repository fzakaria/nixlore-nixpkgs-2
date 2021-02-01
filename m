From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Mon, 01 Feb 2021 17:38:16 +0000
Message-ID: <111570.c771029058@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-771029058
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NorfairKing/nixpkgs/tree/phpfpm-hack I hacked together a solution for our issue here.
It's definitely a bit hacky because it doesn't allow a per-pool php process anymore, for example.
@aanderse I'd still like to see your module :D
