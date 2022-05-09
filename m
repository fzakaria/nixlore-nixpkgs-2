From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: 0.13.2 -> 0.13.3.1
Date: Mon, 09 May 2022 09:37:23 +0000
Message-ID: <172137.c1120876188@nixpkgs.nixlore.dev>
In-Reply-To: <172137@nixpkgs.nixlore.dev>
References: <172137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172137#issuecomment-1120876188
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted to add it as `passthru.tests = { uefiCdrom = nixosTests.boot.uefiCdrom; };`. Not sure if I need to do anything special to make sure this test is not attempted on unsupported platforms.
