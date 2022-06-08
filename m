From: "mitya57" <mitya57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dropbox: Re-add setuptools to propagatedBuildInputs
Date: Wed, 08 Jun 2022 15:24:07 +0000
Message-ID: <176913.c1150065046@nixpkgs.nixlore.dev>
In-Reply-To: <176913@nixpkgs.nixlore.dev>
References: <176913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176913#issuecomment-1150065046
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `pythonImportsCheck` runs in build environment, and that environment has setuptools installed because this package has `format = "setuptools"`?
