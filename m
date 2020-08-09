From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Sun, 09 Aug 2020 09:14:21 +0000
Message-ID: <94983.c671028031@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-671028031
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the description "whether to enable `x`" is fairly unintuitive for a "disable-option". If we actually want to add a "disable"-option, the options should be named accordingly (`disable = mkDisableOption ...`) btw.
