From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Thu, 22 Jul 2021 19:17:46 +0000
Message-ID: <122828.c885169930@nixpkgs.nixlore.dev>
In-Reply-To: <122828@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#issuecomment-885169930
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meta is missing in the files.

OK, I see that placing meta in the single file and reusing it for several derivations is misleading. So I added separate metas for every derivation with their own personalized descriptions.
