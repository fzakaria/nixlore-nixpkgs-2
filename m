From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build 5.10.64-hardened kernel on 21.05
Date: Fri, 17 Sep 2021 13:17:45 +0000
Message-ID: <138203.c921790199@nixpkgs.nixlore.dev>
In-Reply-To: <138203@nixpkgs.nixlore.dev>
References: <138203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138203#issuecomment-921790199
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the hardened patches sometimes lagging behind the vanilla kernels. Let me backport the missing changes
