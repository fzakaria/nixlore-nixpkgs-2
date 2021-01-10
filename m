From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add phpPackage option
Date: Sun, 10 Jan 2021 12:08:32 +0000
Message-ID: <108872.c757465627@nixpkgs.nixlore.dev>
In-Reply-To: <108872@nixpkgs.nixlore.dev>
References: <108872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108872#issuecomment-757465627
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the best option is probably a pattern like `all: [ all.bz2 all.pdlib ]` because this also rules out the possibility of accidentally disabling extensions needed by nextcloud
