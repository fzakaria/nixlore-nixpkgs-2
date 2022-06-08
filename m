From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dropbox: Re-add setuptools to propagatedBuildInputs
Date: Wed, 08 Jun 2022 15:21:19 +0000
Message-ID: <176913.c1150061835@nixpkgs.nixlore.dev>
In-Reply-To: <176913@nixpkgs.nixlore.dev>
References: <176913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176913#issuecomment-1150061835
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yeah, I'm seeing the same thing when trying to import it manually.
But I don't understand why `pythonImportsCheck` doesn't catch it.
The manual even says "This can also be useful in verifying that the package doesn't assume commonly present packages (e.g. setuptools)".
