From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing tests on aarch64-linux
Date: Mon, 08 Nov 2021 14:20:44 +0000
Message-ID: <145022.c963207685@nixpkgs.nixlore.dev>
In-Reply-To: <145022@nixpkgs.nixlore.dev>
References: <145022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145022#issuecomment-963207685
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed some tests that are probably failing because I was using emulation to test locally. It seems to work at least on Ofborg: https://github.com/NixOS/nixpkgs/pull/145022/checks?check_run_id=4139712392
