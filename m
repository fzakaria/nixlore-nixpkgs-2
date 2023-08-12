From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcal: init at 0.9.1
Date: Sat, 12 Aug 2023 14:19:14 +0000
Message-ID: <246058.c1675936602@nixpkgs.nixlore.dev>
In-Reply-To: <246058@nixpkgs.nixlore.dev>
References: <246058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246058#issuecomment-1675936602
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make it work. 
Note to upstream: the default config doesn't mention "PasswordCmd" and I had a weird html error with `qcal -l` when using a wrong caldav error.

I dont know if you are using home-manager (HM) but since recently, HM added accounts for caldav so it would be possible to have hm generate the config for qcal (only khal is supported for now).
