From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: fix infinite recursion with ffmpeg
Date: Wed, 15 Feb 2023 12:59:22 +0000
Message-ID: <216385.c1431330101@nixpkgs.nixlore.dev>
In-Reply-To: <216385@nixpkgs.nixlore.dev>
References: <216385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216385#issuecomment-1431330101
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the proper fix be to use `final`/`self` rather than `prev`/`super` then?

But I can see where you're coming from and sort of agree with the caveat that we still need to inherit Darwin frameworks and I don't like the idea of duplicating that code for every ffmpeg "invocation".
