From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 9.8 -> 10.0
Date: Mon, 22 May 2023 11:26:40 +0000
Message-ID: <218014.c1557048204@nixpkgs.nixlore.dev>
In-Reply-To: <218014@nixpkgs.nixlore.dev>
References: <218014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218014#issuecomment-1557048204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently sage is failing for aarch64-linux and is not even present in darwin hydra, which is fixed by this PR (hopefully x86_64-darwin is just timing out). Going to merge this now since sage is always a difficult child and requires more attention to keep working.

If there is the need for backports, I am sure collares on top of that and can give me a ping to merge.
