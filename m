From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Fri, 21 Jan 2022 08:48:16 +0000
Message-ID: <152348.c1018300719@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1018300719
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you disable the checks for darwin you can merge it, it's ok if it's broken on `aarch64-darwin` since these packages aren't currently building there anyway, and the change makes progress on `x86_64-darwin`. Once it's merged it will make testing and iterating over the changes easier since most of them will be cached.
