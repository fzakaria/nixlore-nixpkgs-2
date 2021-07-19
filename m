From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Mon, 19 Jul 2021 15:38:11 +0000
Message-ID: <130105.r709699530@nixpkgs.nixlore.dev>
In-Reply-To: <130105@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#pullrequestreview-709699530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

Regarding the use of string constants, I don't expect most of them stand the test of an actual change happening, and the indirection could be slightly harmful. `version` is a notable exception. I don't feel very strongly about it though, so I wouldn't delay a merge for it.

Maybe @SuperSandro2000 wants to have another look. Otherwise, good for merge afaic.

Reviewed-by: roberth <roberth@users.noreply.github.com>
