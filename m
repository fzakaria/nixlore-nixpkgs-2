From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.openssh: fix doc
Date: Mon, 16 Jan 2023 00:51:38 +0000
Message-ID: <210998.c1383310832@nixpkgs.nixlore.dev>
In-Reply-To: <210998@nixpkgs.nixlore.dev>
References: <210998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210998#issuecomment-1383310832
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the config is generated correctly but we should add a test with `sshd -T` to check that options are correctly registered.
