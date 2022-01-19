From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Wed, 19 Jan 2022 11:24:08 +0000
Message-ID: <155522.c1016362461@nixpkgs.nixlore.dev>
In-Reply-To: <155522@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#issuecomment-1016362461
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trim the end of strings

You could do so in the type by adding a conversion after the merge function; see `coerceTo`'s merge for an example.
It makes sense to do so, because of the prevalent "end line" interpretation of `\n`, as opposed to "new line".
