From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xorg.config: Extend docs
Date: Mon, 21 Jun 2021 08:15:16 +0000
Message-ID: <127166.c864828352@nixpkgs.nixlore.dev>
In-Reply-To: <127166@nixpkgs.nixlore.dev>
References: <127166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127166#issuecomment-864828352
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I approve of the documentation improvement, can't we change NixOS definitions to come before user definitions?
We could have `mkBefore < definitions from NixOS with mkOrder  < definitions with default order < mkAfter`.

"All configuration is error"
