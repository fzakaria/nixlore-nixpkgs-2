From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Thu, 29 Dec 2022 04:39:28 +0000
Message-ID: <208168.c1367068186@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#issuecomment-1367068186
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the naming of the two functions, I think the original `isCoercibleToString` is clear in what it means: something that can be coerced to a string with `toString`

I would prefer something like `isStringLike` over `isSimpleCoercibleToString`, or just inlining the function in `types.path`

I do agree that `types.path` shouldn't accept a list of strings
