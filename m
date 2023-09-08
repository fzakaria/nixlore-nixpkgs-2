From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] which: enable 64-bit API on 32-bit systems
Date: Fri, 08 Sep 2023 14:18:29 +0000
Message-ID: <253382.c1711748185@nixpkgs.nixlore.dev>
In-Reply-To: <253382@nixpkgs.nixlore.dev>
References: <253382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253382#issuecomment-1711748185
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also proposed upstream fix as https://github.com/CarloWood/which/pull/1. It can't be used downstream as is as it requires quite a bit of explicit code to generate `./configure` script.
