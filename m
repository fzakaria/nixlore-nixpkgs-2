From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Sat, 19 Jun 2021 09:18:26 +0000
Message-ID: <127453.c864380734@nixpkgs.nixlore.dev>
In-Reply-To: <127453@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#issuecomment-864380734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I don't like providing an outdated version of certifi for Python 2 because we shouldn't ship outdated security-related stuff. Maybe it's better not to fix this and mark NixOps 1.7 as broken.
Also, I will unsubscribe from this pull request. Any necessary modifications can be force-pushed to my branch by @NixOS/nixops-committers who should also merge this pull request if they think it's the best solution or create a new one otherwise.
This has been the very last time I put any work into fixing some Python 2 package required by NixOps!
