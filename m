From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Mon, 03 Apr 2023 12:09:35 +0000
Message-ID: <211829.c1494206847@nixpkgs.nixlore.dev>
In-Reply-To: <211829@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#issuecomment-1494206847
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of recent master along with the following changes:
* Update KiKit to 1.3.0 (previously 1.2.0)
* Update pcbnew-transition to 0.3.4 (previously 0.2.0)
* Add solidpython tests
* Add KiKit to `top-level/all-packages.nix` via `toPythonApplication` as it is a hybrid library/application
* Addressed whitespace/style issues from review comments
