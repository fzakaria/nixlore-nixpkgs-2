From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.2 -> 1.8.0
Date: Sat, 04 Mar 2023 07:14:44 +0000
Message-ID: <219450.c1454601262@nixpkgs.nixlore.dev>
In-Reply-To: <219450@nixpkgs.nixlore.dev>
References: <219450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219450#issuecomment-1454601262
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mongosh is using node-analytics, however if the telemetry server is unreachable, the whole mongosh process crashes.
It might be better to introduce a patch to remove this throw.

It's more like a network problem. Although, I'm not aginst it.
