From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtiff: 4.3.0 -> 4.4.0
Date: Thu, 02 Jun 2022 22:00:28 +0000
Message-ID: <175986.c1145386126@nixpkgs.nixlore.dev>
In-Reply-To: <175986@nixpkgs.nixlore.dev>
References: <175986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175986#issuecomment-1145386126
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pillow test also fails (`Tests/test_file_libtiff.py:302: AssertionError`) . Looks like https://github.com/python-pillow/Pillow/pull/6339 may be needed to fix that.
