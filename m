From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 04 Jun 2020 18:31:18 +0000
Message-ID: <89493.c639033416@nixpkgs.nixlore.dev>
In-Reply-To: <89493@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#issuecomment-639033416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and welcome to Nixpkgs :tada: :).

Thank you for your contribution. Since the package you'd like to add to the collection is a pure Bash script, is there a particular reason you can't just clone the project's directory and link it to somewhere in your `$PATH`? I'm a bit opposed to adding such simple Bash scripts to our collection, and the community seems to support this opinion: https://discourse.nixos.org/t/we-need-more-defined-guidelines-for-package-inclusion/3592
