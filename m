From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Fri, 02 Dec 2022 21:49:24 +0000
Message-ID: <203468.c1335875832@nixpkgs.nixlore.dev>
In-Reply-To: <203468@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#issuecomment-1335875832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can certainly revert that part. Passing libxcrypt via buildInputs was required for Python 3.12 to build.
