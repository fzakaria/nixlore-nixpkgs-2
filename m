From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlx-cli: use openssl instead of rustls
Date: Thu, 07 Sep 2023 17:43:52 +0000
Message-ID: <253886.r1615958085@nixpkgs.nixlore.dev>
In-Reply-To: <253886@nixpkgs.nixlore.dev>
References: <253886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253886#pullrequestreview-1615958085
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Indeed, rustls only supports TLS 1.2 and 1.3.
Note that this is partially reverting https://github.com/NixOS/nixpkgs/pull/244607

LGTM re-adding openssl makes sense regarding compatibility.

Reviewed-by: greizgh <greizgh@users.noreply.github.com>
