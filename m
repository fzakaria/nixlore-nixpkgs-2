From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Tue, 18 Jan 2022 22:33:59 +0000
Message-ID: <155522.c1015894863@nixpkgs.nixlore.dev>
In-Reply-To: <155522@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#issuecomment-1015894863
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should also disallow `\r` for good measure.

> not sure the extra type (in this form) is needed though.

I find the `description` more natural.

>  strMatching "[^\n]*" should work just as well (and be faster during eval).

Then the type could be based off that. I think the file has some examples of using `//` for this purpose.
