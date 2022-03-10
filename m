From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.keepassxc: Add regression test for #163482
Date: Thu, 10 Mar 2022 21:49:23 +0000
Message-ID: <163608.c1064536126@nixpkgs.nixlore.dev>
In-Reply-To: <163608@nixpkgs.nixlore.dev>
References: <163608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163608#issuecomment-1064536126
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you add `qt5.enable = true;` so the settings are actually effective, it does indeed crash.
