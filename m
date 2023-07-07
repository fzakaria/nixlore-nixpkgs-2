From: "exploitoverload" <exploitoverload@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloodhound-py: init at 1.6.1
Date: Fri, 07 Jul 2023 06:35:20 +0000
Message-ID: <241851.rc1255314437@nixpkgs.nixlore.dev>
In-Reply-To: <241851.rc1254495727@nixpkgs.nixlore.dev>
References: <241851@nixpkgs.nixlore.dev> <241851.rc1254495727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241851#discussion_r1255314437
X-GitHub-Login: exploitoverload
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

Right, I just checked the repository and it does not contain any tests.
