From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdboot-builder: fix crash in exception handling
Date: Sun, 13 Mar 2022 13:21:52 +0000
Message-ID: <162252.rc825448006@nixpkgs.nixlore.dev>
In-Reply-To: <162252.patch.529b09a729d0@nixpkgs.nixlore.dev>
References: <162252@nixpkgs.nixlore.dev> <162252.patch.529b09a729d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162252#discussion_r825448006
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -15,9 +15,12 @@
>  import datetime
>  import glob
>  import os.path
> -from typing import Tuple, List, Optional
> +from typing import NamedTuple, List, Optional
>  
> -SystemIdentifier = Tuple[Optional[str], int, Optional[str]]
> +class SystemIdentifier(NamedTuple):

TIL. (no action required here)
