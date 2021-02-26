From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10: Pass langJit to preConfigure
Date: Fri, 26 Feb 2021 10:45:28 +0000
Message-ID: <114451.c786567949@nixpkgs.nixlore.dev>
In-Reply-To: <114451@nixpkgs.nixlore.dev>
References: <114451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114451#issuecomment-786567949
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has no impact on Linux and only rebuids `libgccjit` on Darwin and is very likely to fix the problem given that the same fix worked for `gcc9` and was just overlooked for `gcc10`.
