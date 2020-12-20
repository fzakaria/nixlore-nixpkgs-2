From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hstspreload: 2020.6.9 -> 2020.11.21
Date: Sun, 20 Dec 2020 22:41:39 +0000
Message-ID: <107272.c748681370@nixpkgs.nixlore.dev>
In-Reply-To: <107272@nixpkgs.nixlore.dev>
References: <107272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107272#issuecomment-748681370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I was still in the process of reviewing this. Please don't be so hasty.

The package would benefit from a `pythonImportsCheck`, to check whether it can be imported. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck
