From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Mon, 16 Jan 2023 16:26:11 +0000
Message-ID: <210701.r1250431572@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#pullrequestreview-1250431572
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good overall, thank you :)
As one additional thought: could we possibly go without the `extraConfig` option? The WordPress docs list the `@ini_set` only as a fallback for when one can't edit the `php.ini`. Something like #209253 could be of help here, but that could very well be another PR.

Reviewed-by: e1mo <e1mo@users.noreply.github.com>
