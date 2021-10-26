From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Tue, 26 Oct 2021 21:31:14 +0000
Message-ID: <142747.rc736937612@nixpkgs.nixlore.dev>
In-Reply-To: <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r736937612
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -159,6 +159,11 @@ The following methods are available on machine objects:
>  `execute`
>  
>  :   Execute a shell command, returning a list `(status, stdout)`.
> +    Takes an optional parameter `check_return` that defaults to `True`.
> +    Setting this parameter to `false` will not check for the return code

```suggestion
    Setting this parameter to `False` will not check for the return code
```
