From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-06-01 (was: python3: 3.9 -> 3.10)
Date: Thu, 02 Jun 2022 10:53:26 +0000
Message-ID: <175805.c1144723622@nixpkgs.nixlore.dev>
In-Reply-To: <175805@nixpkgs.nixlore.dev>
References: <175805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175805#issuecomment-1144723622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dtc is failing to build: https://hydra.nixos.org/build/178939319

https://git.kernel.org/pub/scm/utils/dtc/dtc.git/log/

One potential fix could be https://git.kernel.org/pub/scm/utils/dtc/dtc.git/commit/?id=383e148b70a47ab15f97a19bb999d54f9c3e810f

---

Also currently looking at why poetry fails.

---

Fixed dtc and poetry.
