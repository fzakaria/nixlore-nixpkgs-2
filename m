From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sun, 03 Dec 2023 10:27:39 +0000
Message-ID: <228099.c1837436197@nixpkgs.nixlore.dev>
In-Reply-To: <228099@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#issuecomment-1837436197
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this and amended it as follows:

* `format = "pyproject"` -> `pyproject = true`
* added a comment to glyphsets explaining why `pythonRelaxDepsHook` doesn't work
* handle pytest import path problems in kurbopy in a cleaner way, with an explanatory comment
