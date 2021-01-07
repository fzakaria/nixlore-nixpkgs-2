From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 07 Jan 2021 15:57:29 +0000
Message-ID: <108041.c756204861@nixpkgs.nixlore.dev>
In-Reply-To: <108041@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#issuecomment-756204861
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following issues got detected with the above build packages.
> Please fix at least the ones listed with your changed packages:

Added `doCheck = false` and `pythonImportsCheck` to sip5.
