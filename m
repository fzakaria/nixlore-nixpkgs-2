From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule`: `makeWrapperArgs` produces unexpected Bash array elements
Date: Wed, 01 Mar 2023 10:07:07 +0000
Message-ID: <218449.c1449768800@nixpkgs.nixlore.dev>
In-Reply-To: <218449@nixpkgs.nixlore.dev>
References: <218449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218449#issuecomment-1449768800
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comment. That's frustrating. I wonder if `buildDotnetModule` should have an argument `makeWrapperArgs` at all, if it works _sometimes_.

Also, I think manipulating `makeWrapperArgs` in `preFixup` does not work as the `preFixupPhases` defined by `buildDotnetModule` run first.
