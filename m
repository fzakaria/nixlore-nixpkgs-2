From: "xavierleroy" <xavierleroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move CompCert into coqPackages.
Date: Wed, 09 Jun 2021 12:19:58 +0000
Message-ID: <126214.c857646774@nixpkgs.nixlore.dev>
In-Reply-To: <126214@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214#issuecomment-857646774
X-GitHub-Login: xavierleroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Menhir >= 20210419 breaks compatibility with CompCert <= 3.8.   Use CompCert 3.9 or an older Menhir.

Your log show a failure on `cparser/Parser.vo` that has nothing to do with the warnings on `/lib/Coqlib.v`.
