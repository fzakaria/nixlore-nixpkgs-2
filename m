From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:16:04 +0000
Message-ID: <120009.r640523214@nixpkgs.nixlore.dev>
In-Reply-To: <120009@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#pullrequestreview-640523214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry about the amount of changes.

collected:

- setuptools-scm goes into nativeBuildInputs
- https should be used for GitHub
- pythonImportsCheck are really nice to have even when checkPhase is run
- pytest should be executed explicitly through pytestCheckHook to avoid silent failures in the future
- if nose is used please executed that directly instead of through setuptools check or pytest
- the new line after ``}:`` is just stylistic
