From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Thu, 24 Jun 2021 09:16:09 +0000
Message-ID: <127453.c867478498@nixpkgs.nixlore.dev>
In-Reply-To: <127453@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#issuecomment-867478498
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also use a recent version of certifi and disable the test for the `contents()` function. The function is broken but it didn't even exist on 2019.11.28. This wouldn't break existing Python 2.7 code where the new function has never worked. Ugly, but having newer certificates is better, I think.
