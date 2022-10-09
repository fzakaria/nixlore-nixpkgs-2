From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Sun, 09 Oct 2022 13:22:55 +0000
Message-ID: <194908.rc990788499@nixpkgs.nixlore.dev>
In-Reply-To: <194908.rc990783424@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.rc990783424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r990788499
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -12,27 +12,31 @@
> [...]
>  class UpdateFailedException(Exception):
>      pass
>  
>  def eprint(*args, **kwargs):
>      print(*args, file=sys.stderr, **kwargs)
>  
> -async def check_subprocess(*args, **kwargs):
> +async def check_subprocess_output(*args, **kwargs):

Updated to `check_subprocess_outputs` :+1:
