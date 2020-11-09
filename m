From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Use --without-system-libnumbertext instead of --disable-libnumbertext
Date: Mon, 09 Nov 2020 11:58:52 +0000
Message-ID: <103185.c723969006@nixpkgs.nixlore.dev>
In-Reply-To: <103185@nixpkgs.nixlore.dev>
References: <103185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103185#issuecomment-723969006
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> It is generated indiscriminately from the hopefully-full list of downloads the build system knows about.
>
>libnumbertext was disabled, so now it would be downloaded as external. I was wondering, if I need to add it immediately, but maybe you will add it upon the next version increment.

It should be alredy there — unused downloads are still generated (and downloaded)
