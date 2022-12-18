From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-vaapi-driver: unstable-2022-12-01 -> 0.0.8
Date: Sun, 18 Dec 2022 11:30:47 +0000
Message-ID: <206673.c1356778329@nixpkgs.nixlore.dev>
In-Reply-To: <206673@nixpkgs.nixlore.dev>
References: <206673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206673#issuecomment-1356778329
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vainfo` is happy, but can't get firefox working on my optimus system.

I needed `MOZ_DISABLE_RDD_SANDBOX=1` and `NVD_BACKEND=direct` set for it to work for me.

EDIT: Just realized I missed the Optimus part in this message, but it does work on non-Optimus.
