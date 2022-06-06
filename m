From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TextLevenshteinXS: init at 0.03
Date: Mon, 06 Jun 2022 13:43:14 +0000
Message-ID: <176550.r996632316@nixpkgs.nixlore.dev>
In-Reply-To: <176550@nixpkgs.nixlore.dev>
References: <176550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176550#pullrequestreview-996632316
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but would like to point out that on CPAN there are two distributions:
- https://metacpan.org/dist/Text-LevenshteinXS (latest from 2004, used in this PR)
- https://metacpan.org/dist/Text-Levenshtein-XS (latest from 2016, with utf8 support)

The distribution names will normalize to the same attribute `TextLevenshteinXS` and would cause some issues down the line if both are added.

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
