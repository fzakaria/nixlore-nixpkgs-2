From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: 12.0.1 -> 13.0.0
Date: Fri, 01 Sep 2023 15:56:47 +0000
Message-ID: <252624.c1702970782@nixpkgs.nixlore.dev>
In-Reply-To: <252624@nixpkgs.nixlore.dev>
References: <252624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252624#issuecomment-1702970782
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim we haven't added support for pyarrow 13 yet. It looks like most things work, but I'd guess all the new stuff around pandas and pyarrow types is causing this breakage in ibis.
