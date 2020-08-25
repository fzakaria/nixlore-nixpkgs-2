From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: use pythons logging module
Date: Tue, 25 Aug 2020 08:56:19 +0000
Message-ID: <96254.rc476289191@nixpkgs.nixlore.dev>
In-Reply-To: <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
References: <96254@nixpkgs.nixlore.dev> <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96254#discussion_r476289191
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -381,16 +313,16 @@ def systemctl(self, q: str, user: Optional[str] = None) -> Tuple[int, str]:
>          return self.execute("systemctl {}".format(q))
>  
>      def require_unit_state(self, unit: str, require_state: str = "active") -> None:
> -        with self.nested(
> +        logger.info(

`self.`?
