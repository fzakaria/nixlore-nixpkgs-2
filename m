From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 21 Aug 2022 00:47:48 +0000
Message-ID: <161805.r1079603216@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#pullrequestreview-1079603216
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looked through module and it all looks good 👍

A few additional comments:
- huge number of options, but this (unfortunately) seems "natural" (see RFC 42) considering the application requires environment variables instead of a config file
  - side note to self and anyone interested: we should amend RFC 42 with an explanation of how to apply to software that can only be configured via environment variables
- i didn't notice any code to call the cron job
- awesome work not using `EnvironmentFile` for secrets... it makes the `nix` code terrible in comparison, but what you did is the correct and secure way to do things 👍

10/10 would merge this module.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
