From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle builtin modules better
Date: Thu, 02 Jul 2020 18:42:11 +0000
Message-ID: <92081.c653164750@nixpkgs.nixlore.dev>
In-Reply-To: <92081@nixpkgs.nixlore.dev>
References: <92081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92081#issuecomment-653164750
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it, can we also handle module arguments properly (in the spirit of https://github.com/NixOS/nixpkgs/pull/66235/files)?
Currently they are detected as separate modules. It should amount to throwing away any additional input from the first whitespace in a module name (I hope kernel modules are not allowed to contain whitespace..).
