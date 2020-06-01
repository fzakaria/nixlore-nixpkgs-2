From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.custom_printf: remove at 112.24.00
Date: Mon, 01 Jun 2020 15:17:15 +0000
Message-ID: <89151.c636917726@nixpkgs.nixlore.dev>
In-Reply-To: <89151@nixpkgs.nixlore.dev>
References: <89151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89151#issuecomment-636917726
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericbmerritt maintainer, wasn't CC'd
LGTM, version was out of date & upstream says it's deprecated https://github.com/janestreet-deprecated/custom_printf. Maybe include note that they have in header in the commit (i.e. use ``ppx_custom_printf`` instead).
