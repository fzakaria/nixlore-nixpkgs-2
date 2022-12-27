From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless-ngx: fix module 1.10.2
Date: Tue, 27 Dec 2022 15:39:53 +0000
Message-ID: <207754.c1365992123@nixpkgs.nixlore.dev>
In-Reply-To: <207754@nixpkgs.nixlore.dev>
References: <207754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207754#issuecomment-1365992123
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think management of the NLTK data files should be added as well, see e.g. https://github.com/paperless-ngx/paperless-ngx/pull/2129/files for the upstream docker image changes they decided to do. We could fetch the NLTK data files using `fetchzip` and populate the `PAPERLESS_NLTK_DIR` env var accordingly.
