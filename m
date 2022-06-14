From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.schwifty: init at 2022.6.0
Date: Tue, 14 Jun 2022 11:38:41 +0000
Message-ID: <177025.c1155068767@nixpkgs.nixlore.dev>
In-Reply-To: <177025@nixpkgs.nixlore.dev>
References: <177025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177025#issuecomment-1155068767
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included comments by @fabaff, fixed build and rebased on master again.

I decided to just include pytest-cov under `checkInputs` instead of patching its usage, as feels easier to maintain this way. Hope that makes sense.
