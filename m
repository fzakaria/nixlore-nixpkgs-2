From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.packaging: 20.9 -> 21.3
Date: Sun, 14 Nov 2021 12:56:08 +0000
Message-ID: <145735.r805468665@nixpkgs.nixlore.dev>
In-Reply-To: <145735@nixpkgs.nixlore.dev>
References: <145735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145735#pullrequestreview-805468665
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to go to `staging` instead of `master`.

- `six` seems to be not longer a [requirement](https://github.com/pypa/packaging/blob/main/setup.py#L51).
- Please add `pythonImportsCheck`
- `checkInputs` could be removed as the tests are not executed
