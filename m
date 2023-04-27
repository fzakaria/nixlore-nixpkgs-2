From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 27 Apr 2023 19:30:48 +0000
Message-ID: <215450.c1526251592@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1526251592
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a bit of shuffling recently and playwright.browsers does'nt exist anymore pkgs/development/python-modules/playwright/default.nix . You can use `playwright-driver.browsers` instead. 
Btw I am looking for insight on how people use playwright if you wanna comment on https://github.com/NixOS/nixpkgs/issues/217693
You might be interested in trying out https://github.com/NixOS/nixpkgs/pull/227071 too
