From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjfx11: 11.0.3+1 -> 11.0.11+1, openjdk{11,12,13,14}: enableJavaFX by default
Date: Wed, 07 Dec 2022 09:00:03 +0000
Message-ID: <204852.c1340610927@nixpkgs.nixlore.dev>
In-Reply-To: <204852@nixpkgs.nixlore.dev>
References: <204852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204852#issuecomment-1340610927
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that may reduce the impact of the security issues is just disable WebKit from `openjfx` by default. At least the few packages that I tested doesn't seem to use it, and being as big as WebKit is this is a major source of security issues.

What do you think @fabianhjr? If I do so I will do for all `openjfk` derivations since they are also out of date.
