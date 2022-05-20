From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Fri, 20 May 2022 00:57:02 +0000
Message-ID: <173568.c1132338647@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1132338647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But with this PR it fails:
>
> ```
> error: A definition for option `foo' is not of type `list of strings'. Definition values:
>        - In `<unknown-file>':
>            [
>              {
>                _type = "if";
>                condition = true;
>                content = "test";
>            ...
> ```
Please see the latest push, with which this test passes.

I have tried all the test cases mentioned so far in this PR and get the same results with or without this PR (making sure to include the most recent commit).
