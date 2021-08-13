From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Fri, 13 Aug 2021 12:39:28 +0000
Message-ID: <130116.c898430098@nixpkgs.nixlore.dev>
In-Reply-To: <130116@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#issuecomment-898430098
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been more precise, there are multiple decisions to be made here:

- (When) should we change the default Thunderbird to 91 on 21.05?
- Should Thunderbird 91 on 21.05 use the Firefox expression?
- Should Thunderbird 78 on 21.05 use the Firefox expression?

All of these can be answered independently from eachother.

One possibility: We backport this (Thunderbird 78 and 91 use the Firefox expression), but leave the default Thunderbird version at 78 for a bit.
Another possibility: We leave Thunderbird 78 as-is, using its own expression, and create a seperate 91 packaging using the Firefox expression. We leave the default Thunderbird version at 78 for a bit.
