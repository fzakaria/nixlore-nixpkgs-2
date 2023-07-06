From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloodhound-py: init at 1.6.1
Date: Thu, 06 Jul 2023 14:06:14 +0000
Message-ID: <241851.rc1254495727@nixpkgs.nixlore.dev>
In-Reply-To: <241851.patch.adb14254a276@nixpkgs.nixlore.dev>
References: <241851@nixpkgs.nixlore.dev> <241851.patch.adb14254a276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241851#discussion_r1254495727
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bloodhound-py/default.nix b/pkgs/tools/security/bloodhound-py/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    impacket
> +    ldap3
> +    dnspython
> +  ];
> +
> +  doCheck = false;

there should be a comment explaining why
