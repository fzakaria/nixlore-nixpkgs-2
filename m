From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Wed, 25 May 2022 00:56:01 +0000
Message-ID: <173949.c1136575569@nixpkgs.nixlore.dev>
In-Reply-To: <173949@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#issuecomment-1136575569
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't we have a lib function already which does something similar?

`lib.strings.toInt` previously supported this functionality but it was unintentionally removed when the backend was replaced.

The only similar functionality in `lib` would be the inverse, `lib.strings.fixedWithNumber` which creates a string with zero padding from a number rather than read a string with zero padding.
