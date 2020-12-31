From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] setup-hooks/strip: more robust stripping
Date: Thu, 31 Dec 2020 22:23:57 +0000
Message-ID: <104163.c753217969@nixpkgs.nixlore.dev>
In-Reply-To: <104163@nixpkgs.nixlore.dev>
References: <104163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104163#issuecomment-753217969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add the ``2>/dev/null`` to silence a lot of errors like ``strip:/nix/store/n87skynl3rym4n1v9m8c8sxs5dg9nvb9-python3.8-cfn-lint-0.35.1/lib/python3.8/site-packages/cfnlint/rules/resources/ectwo/__pycache__/Ebs.cpython-38.pyc: file format not recognized`` especially when building python or js projects?
