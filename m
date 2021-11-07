From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Sun, 07 Nov 2021 01:44:01 +0000
Message-ID: <144955.c962537322@nixpkgs.nixlore.dev>
In-Reply-To: <144955@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#issuecomment-962537322
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  1 package built:
>
>
- python38Packages.pur (python39Packages.pur)
>

Well, actually this looks wrong. Maybe the `python3.override` here is doing something bizarre? Or it is a bug on `nixpkgs-review`?
