From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.setuptools: bootstrapping changed
Date: Tue, 23 Mar 2021 09:36:22 +0000
Message-ID: <117014.c804757214@nixpkgs.nixlore.dev>
In-Reply-To: <117014@nixpkgs.nixlore.dev>
References: <117014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117014#issuecomment-804757214
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'm not sure how it was working previously.

setuptools supports pep517 again, so there is a pyproject.toml that takes precedence. Removing it gives the old situation.
