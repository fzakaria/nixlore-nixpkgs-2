From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv 4.7.0 in nixpkgs master has link errors
Date: Sat, 04 Feb 2023 16:12:33 +0000
Message-ID: <214124.c1416791244@nixpkgs.nixlore.dev>
In-Reply-To: <214124@nixpkgs.nixlore.dev>
References: <214124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214124#issuecomment-1416791244
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just finished bisecting nixpkgs: The commit [8c80bd08b7e39229947d55104d1871f5066437d9](https://github.com/NixOS/nixpkgs/commit/8c80bd08b7e39229947d55104d1871f5066437d9) breaks it for me. @trofi do you have any insights on that?
> 
> I am trying staging now following your suggestion and will report back.

Yeah, my apologies for the breakage. That change was reverted for a very similar reason in https://github.com/NixOS/nixpkgs/pull/213185 and is in `staging-next` now. Can you try that one instead? That hopefully should not be too many rebuilds on you.
