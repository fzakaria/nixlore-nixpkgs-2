From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Fri, 16 Apr 2021 13:26:59 +0000
Message-ID: <119376.c821177432@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-821177432
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like qutebrowser's version parser has no problems with the commit hash after the version.

Yep, any non-numeric suffix is [deliberately ignored](https://github.com/qutebrowser/qutebrowser/blob/v2.2.0/qutebrowser/utils/utils.py#L119-L120) at the moment. Since PyQt development version numbers also look like `5.15.3.dev2101281751` I *think* this will probably stay that way.
