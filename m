From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: always restart service on failure
Date: Mon, 31 Aug 2020 23:46:28 +0000
Message-ID: <96769.c684105798@nixpkgs.nixlore.dev>
In-Reply-To: <96769@nixpkgs.nixlore.dev>
References: <96769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96769#issuecomment-684105798
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that if the OOM killer is responsible for shutting down the service, it will not be restarted if `Restart = on-failure` - we need `always` for that.
