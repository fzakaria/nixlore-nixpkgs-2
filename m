From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OnlyOffice do not launch due to GLIBCXX not found.
Date: Mon, 27 Feb 2023 18:56:13 +0000
Message-ID: <218238.c1446882198@nixpkgs.nixlore.dev>
In-Reply-To: <218238@nixpkgs.nixlore.dev>
References: <218238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218238#issuecomment-1446882198
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gcc-unwrapped.lib` to `runtimeInputs` seems to fix it. https://github.com/NixOS/nixpkgs/pull/218665
