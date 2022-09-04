From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Sun, 04 Sep 2022 14:42:19 +0000
Message-ID: <189522.rc962325630@nixpkgs.nixlore.dev>
In-Reply-To: <189522.patch.cbf720c53c16@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.patch.cbf720c53c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r962325630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -  version = "3.22";
> +  version = "3.24";
>  
> -  src = fetchurl {
> -    url = "ftp://ftp.fu-berlin.de/pub/unix/mail/procmail/procmail-${version}.tar.gz";
> -    sha256 = "05z1c803n5cppkcq99vkyd5myff904lf9sdgynfqngfk9nrpaz08";
> +  sendmail = msmtp;
> +

```suggestion
```
