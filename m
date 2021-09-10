From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obitools3: 3.0.0-beta14 -> 3.0.1b11
Date: Fri, 10 Sep 2021 19:06:24 +0000
Message-ID: <136967.c917143083@nixpkgs.nixlore.dev>
In-Reply-To: <136967@nixpkgs.nixlore.dev>
References: <136967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136967#issuecomment-917143083
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you either fix aarch64 (probably by removing -sse2 from the build system with substituteInPlace) or remove it from meta.platforms?
