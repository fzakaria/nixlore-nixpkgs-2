From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral-gui: fix build by using compatible maestral library
Date: Mon, 01 Aug 2022 17:20:57 +0000
Message-ID: <184177.c1201492447@nixpkgs.nixlore.dev>
In-Reply-To: <184177@nixpkgs.nixlore.dev>
References: <184177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184177#issuecomment-1201492447
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redid the PR using `overridePythonAttrs`.
@peterhoeg I'm not sure what else I can do to shrink the `PYTHONPATH` code, I already copied your changes to maestral in maestral-qt.
