From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Tue, 07 Jul 2020 01:09:25 +0000
Message-ID: <90430.c654540381@nixpkgs.nixlore.dev>
In-Reply-To: <90430@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#issuecomment-654540381
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments @FRidh.
I merged the patches from #22774.

The `pythonEnv` does not seem to have the newt snack package in it. I've looked at many python packages that exported a python library and I still don't understand why the snack package is not picked up.
