From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: disabled tests on x86_64-darwin
Date: Mon, 19 Sep 2022 09:30:54 +0000
Message-ID: <191892.c1250787011@nixpkgs.nixlore.dev>
In-Reply-To: <191892@nixpkgs.nixlore.dev>
References: <191892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191892#issuecomment-1250787011
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I still see SIGILL during compilation: https://hydra.nixos.org/job/nixpkgs/staging-next/rustc.x86_64-darwin
