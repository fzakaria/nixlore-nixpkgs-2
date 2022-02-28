From: "dasisdormax" <dasisdormax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astc-encoder: 3.3 -> 3.4
Date: Mon, 28 Feb 2022 13:31:08 +0000
Message-ID: <162133.c1054259563@nixpkgs.nixlore.dev>
In-Reply-To: <162133@nixpkgs.nixlore.dev>
References: <162133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162133#issuecomment-1054259563
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I tested the new version and the program itself works as expected.

However, I noticed a slight issue, which apparently existed for some versions already. The output of `astcenc` and `astcenc -h` showed an incorrect copyright year (2011-1980).

~~~
astcenc v3.4.0, 64-bit sse2
Copyright 2011-1980 Arm Limited, all rights reserved

...
~~~

To me, this seems to be based on some build timestamp. Does this need to be fixed before merging?
