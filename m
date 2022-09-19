From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] cosign: apply patch for CVE-2022-35929
Date: Mon, 19 Sep 2022 06:59:38 +0000
Message-ID: <187071.c1250639116@nixpkgs.nixlore.dev>
In-Reply-To: <187071@nixpkgs.nixlore.dev>
References: <187071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187071#issuecomment-1250639116
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah at this point it is probably the safer choice we have. I'm not feeling overly confident crafting a patch to backport for CVE-2022-36056 (and the patch itself can be considered a breaking change).

I will create a PR to update cosign to 1.12.0 on 22.05 today.
