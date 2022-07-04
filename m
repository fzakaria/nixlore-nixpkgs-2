From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: 2.1 -> 2.2
Date: Mon, 04 Jul 2022 20:11:56 +0000
Message-ID: <180162.c1174249212@nixpkgs.nixlore.dev>
In-Reply-To: <180162@nixpkgs.nixlore.dev>
References: <180162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180162#issuecomment-1174249212
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyinfra is still marked as insecure due to CVE-2015-3206 caused by the dependency pywinrm, or kerberos respectively.
A fix was proposed with PR https://github.com/NixOS/nixpkgs/pull/180161
