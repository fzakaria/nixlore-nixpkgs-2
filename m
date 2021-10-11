From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: 0.9.27 -> unstable-2021-10-09
Date: Mon, 11 Oct 2021 00:08:42 +0000
Message-ID: <141201.c939579237@nixpkgs.nixlore.dev>
In-Reply-To: <141201@nixpkgs.nixlore.dev>
References: <141201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141201#issuecomment-939579237
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I played around with it a bit but wasn't able to get the tests to pass on darwin (or get it to compile any executables tbh, still complains about missing libc symbols such as printf). So I'd say to just remove the darwin bits and keep it limited to platforms.linux for now.

removed the darwin bits


my previous comment points to the commit in which the platforms is set to unix
