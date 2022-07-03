From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 3.8.1 - 4.0.0
Date: Sun, 03 Jul 2022 19:46:11 +0000
Message-ID: <180012.c1173160445@nixpkgs.nixlore.dev>
In-Reply-To: <180012@nixpkgs.nixlore.dev>
References: <180012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180012#issuecomment-1173160445
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua alias is already at 5.4 and is defined in `all-packages.nix` (i think) and is passed into this drv.

On July 3, 2022 12:30:20 PM PDT, superherointj ***@***.***> wrote:
>> Lua does changes from version to version, so if they advise using 5.4 it's better to do it. I just tested it and it builds fine.
>
>You could open a new PR for bumping `lua` alias to latest (5.4). And make sure to ask `lua` users/maintainers to provide feedback on it.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/180012#issuecomment-1173158286
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
