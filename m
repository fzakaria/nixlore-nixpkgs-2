From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.5.0 -> 4.5.1
Date: Sat, 24 Jun 2023 11:52:27 +0000
Message-ID: <239544.c1605427343@nixpkgs.nixlore.dev>
In-Reply-To: <239544@nixpkgs.nixlore.dev>
References: <239544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239544#issuecomment-1605427343
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> > This issue affects libtiff versions 4.x.
>> 
>> So 22.11 will need some patches backported.
>
> I took a quick look, the patches for CVE-2023-25434 (https://gitlab.com/libtiff/libtiff/-/commit/69818e2f2d246e6631ac2a2da692c3706b849c38) and CVE-2023-26965 (https://gitlab.com/libtiff/libtiff/-/commit/ec8ef90c1f573c9eb1f17d6a056aa0015f184acf) do not apply cleanly on top of the 4.4.0 used in 22.11 :/ 

Maybe other distros have patches for 4.4.x?
