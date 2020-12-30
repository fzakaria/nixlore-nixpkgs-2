From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs2nix: update to fix locale issues and a missing elpa package
Date: Wed, 30 Dec 2020 20:29:59 +0000
Message-ID: <107839.r560191439@nixpkgs.nixlore.dev>
In-Reply-To: <107839@nixpkgs.nixlore.dev>
References: <107839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107839#pullrequestreview-560191439
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works well and seems to fix the locale issue. Tested by running the `update-elpa` script with `env -u LANG` which crashed the previous version.

Reviewed-by: talyz <talyz@users.noreply.github.com>
