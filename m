From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Fri, 30 Dec 2022 19:09:29 +0000
Message-ID: <175586.c1368056726@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1368056726
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkEnableOption` should be able to handle both and emit options in kind. if `mkAliasOptionModule` (or others) can't do that during the transitional period that could well be regarded as a bug. nobody should be forced to support markdown **yet**
