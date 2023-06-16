From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pr-template: Move contributor instructions to CONTRIBUTING.md
Date: Fri, 16 Jun 2023 14:10:43 +0000
Message-ID: <238019.c1594747015@nixpkgs.nixlore.dev>
In-Reply-To: <238019@nixpkgs.nixlore.dev>
References: <238019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238019#issuecomment-1594747015
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Best case is that ofBorg builds the package attributes mentioned in the commit message. Worst cases span from nothing being built, because an alias was given, or CI failures get ignored.

> Some attributes of course have a nixos test attached, and that is great. Most attributes don't, and it might not be feasible to make that happen. Starting some executable and interacting with it is still the most valuable test scenario for most packages.

I would go further and say that if we want to go the CI route, it also means we introduce blocking status check whenever the attributes are not found / understood, etc. Which will make it massively more painful for everyone who doesn't understand the regex mechanism.
