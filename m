From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 6.4.3.2 -> 7.0.0.3
Date: Thu, 27 Aug 2020 21:06:39 +0000
Message-ID: <96474.c682190940@nixpkgs.nixlore.dev>
In-Reply-To: <96474@nixpkgs.nixlore.dev>
References: <96474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96474#issuecomment-682190940
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is there a reason for keeping the `/src/../extern/` like that? It can be replaced with just `/extern/`, no?

I am not sure it is guaranteed for HTTP paths, but probably it is true in every reasonable case.

But as these files are generated, it makes sense to keep the simplest generator that works as long as it keeps working…
