From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: 1.9.2 -> 1.9.13.2
Date: Fri, 19 Nov 2021 22:11:26 +0000
Message-ID: <146577.c974506145@nixpkgs.nixlore.dev>
In-Reply-To: <146577@nixpkgs.nixlore.dev>
References: <146577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146577#issuecomment-974506145
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `enableParallelBuilding` since this makes building MAME flaky (and those are exacly the cores that are taking the longest to compile).
