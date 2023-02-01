From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 01 Feb 2023 20:27:06 +0000
Message-ID: <175000.r1279810084@nixpkgs.nixlore.dev>
In-Reply-To: <175000@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#pullrequestreview-1279810084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, that looks pretty good already. Two issues:

- The module should use the `settings` option and the formatter from RFC42
- The tests should be in its own commit `nixos/tests/opensearch: init`.

Check the botamusique module for an example on how those bits work.
