From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycli: skip broken test
Date: Mon, 06 Feb 2023 19:01:55 +0000
Message-ID: <214972.c1419594318@nixpkgs.nixlore.dev>
In-Reply-To: <214972@nixpkgs.nixlore.dev>
References: <214972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214972#issuecomment-1419594318
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about [using pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook)? That way, the test can be specified in `pytestFlagsArray` or `disabledTests`.
