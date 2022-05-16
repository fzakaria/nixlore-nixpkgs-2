From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-parse: drop `no-sign-conversion` compile flag
Date: Mon, 16 May 2022 08:22:35 +0000
Message-ID: <173037.c1127375393@nixpkgs.nixlore.dev>
In-Reply-To: <173037@nixpkgs.nixlore.dev>
References: <173037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173037#issuecomment-1127375393
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case it has been fixed upstream so I'm not sure if we want to do something with such a wide impact. Also I did not check if the recent errors we see is because the `Werror` flag has been recently set or if we see new errors because of the GCC upgrade.
