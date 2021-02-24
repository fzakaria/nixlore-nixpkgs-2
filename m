From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.signify: init at 0.3.0
Date: Wed, 24 Feb 2021 23:37:13 +0000
Message-ID: <114054.c785465220@nixpkgs.nixlore.dev>
In-Reply-To: <114054@nixpkgs.nixlore.dev>
References: <114054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114054#issuecomment-785465220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry, but the nix-review is wrong here.

It isn't. It only detects pytestCheckHook in checkInputs and not ``python setup.py test``. Never the less should the pythonImportsCheck be added and the tests could be executed with pytestCheckHook to easily disable tests in the future and keep them working when setuptools drops test.
