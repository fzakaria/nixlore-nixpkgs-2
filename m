From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbox-agent: init at unstable-2023-03-19
Date: Mon, 01 Apr 2024 22:34:52 +0000
Message-ID: <244549.rc1546924977@nixpkgs.nixlore.dev>
In-Reply-To: <244549.patch.dba4f6d50f68@nixpkgs.nixlore.dev>
References: <244549@nixpkgs.nixlore.dev> <244549.patch.dba4f6d50f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244549#discussion_r1546924977
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox-agent/package.nix b/pkgs/by-name/ne/netbox-agent/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  pythonImportsCheck = [ "netbox_agent" ];
> +
> +  meta = with lib; {
> +    description = "Netbox agent to run on your infrastructure's servers";
> +    homepage = "https://github.com/Solvik/netbox-agent";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

put me and yourself as a maintainer
