From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytestCheckHook: Add disabledTestFiles option
Date: Sun, 24 Jan 2021 16:57:30 +0000
Message-ID: <108529.c766393899@nixpkgs.nixlore.dev>
In-Reply-To: <108529@nixpkgs.nixlore.dev>
References: <108529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108529#issuecomment-766393899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does it fail?

E.g.
```
Executing pytestCheckPhase
Disabled test file "tests/unit/create/test_creator.py tests/unit/seed/embed/test_bootstrap_link_via_app_data.py" does not exist. Aborting
```
