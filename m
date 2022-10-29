From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy: 1.4.41 -> 1.4.42
Date: Sat, 29 Oct 2022 09:21:04 +0000
Message-ID: <196318.c1295781600@nixpkgs.nixlore.dev>
In-Reply-To: <196318@nixpkgs.nixlore.dev>
References: <196318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196318#issuecomment-1295781600
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the tests in `python3Packages.starlette` and consequently blocks very many other builds.  Update to latest release from PR #193923 didn't help that.

I found this discussed just in https://github.com/encode/databases/issues/512
