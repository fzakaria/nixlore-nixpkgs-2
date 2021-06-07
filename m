From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldb: fix python lldb library
Date: Mon, 07 Jun 2021 19:03:23 +0000
Message-ID: <126091.c856184692@nixpkgs.nixlore.dev>
In-Reply-To: <126091@nixpkgs.nixlore.dev>
References: <126091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126091#issuecomment-856184692
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to ensure this continues working I'd consider adding a very basic test for it. Perhaps through `installCheckPhase` or `passthru.tests`?
