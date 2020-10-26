From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 13:44:56 +0000
Message-ID: <101760.r516786995@nixpkgs.nixlore.dev>
In-Reply-To: <101760@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#pullrequestreview-516786995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has an entrypoint, which is basically an executable. It would therefore be appropriate to define it in `all-packages.nix` using `toPythonApplication`.

https://github.com/coddingtonbear/python-myfitnesspal/blob/782a0f7f6ffdb1ed2ae6e223774c18a5876f0035/setup.py#L27

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function
