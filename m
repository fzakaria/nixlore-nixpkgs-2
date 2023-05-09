From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1: init at 1.4.48
Date: Tue, 09 May 2023 23:09:30 +0000
Message-ID: <230967.c1541001538@nixpkgs.nixlore.dev>
In-Reply-To: <230967@nixpkgs.nixlore.dev>
References: <230967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230967#issuecomment-1541001538
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware there can be only one version of each library in a PYTHONPATH. Any application or library using any of the packages modified here would have to be using SQLAlchemy 1 in any event, as these packages don't work with SQLAlchemy 2. Adding a `sqlalchemy_1` derivation seemed like a good way to support that case; what would you recommend instead? Mark all of the affected packages as broken?
