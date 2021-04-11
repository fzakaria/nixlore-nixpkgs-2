From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubepug: init at 1.1.3
Date: Sun, 11 Apr 2021 20:39:00 +0000
Message-ID: <119159.rc611243160@nixpkgs.nixlore.dev>
In-Reply-To: <119159.patch.81ddd516d3a5@nixpkgs.nixlore.dev>
References: <119159@nixpkgs.nixlore.dev> <119159.patch.81ddd516d3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119159#discussion_r611243160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubepug/default.nix b/pkgs/development/tools/kubepug/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Checks a Kubernetes cluster for objects using deprecated API versions";
> +    homepage = "https://github.com/rikatz/kubepug";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mausch ];
> +  };
> +}
> +

One final new line to much.
