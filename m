From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Sat, 13 Feb 2021 07:37:38 +0000
Message-ID: <104694.c778577567@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-778577567
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pythonImportsCheckPhase` is indeed ran, however there are no tests in the archive from Pypi. I very much don't want to fetch this package from github as it is split in multiple repos and don't want to have the burden of checking them all to update this package. Plus, it uses the buildozer tool which I know nothing about.
