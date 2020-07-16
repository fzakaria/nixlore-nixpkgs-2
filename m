From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 8.0.11 -> 8.0.12
Date: Thu, 16 Jul 2020 03:08:40 +0000
Message-ID: <93204.c659130394@nixpkgs.nixlore.dev>
In-Reply-To: <93204@nixpkgs.nixlore.dev>
References: <93204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93204#issuecomment-659130394
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On July 16, 2020 2:24:52 AM UTC, zowoq <notifications@github.com> wrote:
>@zowoq commented on this pull request.
>
>
>
>> @@ -2,16 +2,18 @@
>
> buildGoModule rec {
>   pname = "croc";
>-  version = "8.0.11";
>+  version = "8.0.12";
>+
>+  goDeps = ./deps.nix;
>
>This is a no op with `buildGoModule`.
>

My bad! Will fix ASAP! 😅
