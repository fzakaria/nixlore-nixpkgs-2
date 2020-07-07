From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: 2.6.5 -> 2.8.0
Date: Tue, 07 Jul 2020 07:34:28 +0000
Message-ID: <92471.r443633639@nixpkgs.nixlore.dev>
In-Reply-To: <92471@nixpkgs.nixlore.dev>
References: <92471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92471#pullrequestreview-443633639
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This version bump looks good.

Result of `nixpkgs-review pr 92471` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- gscan2pdf

Note though that `scanimage` is assumed to be in the environment, see `lib/perl5/site_perl/5.30.3/Gscan2pdf/Frontend/CLI.pm`. @pacien probably `${saneBackends}/bin` should be added to `PATH` as well while wrapping?

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
