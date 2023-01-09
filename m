From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlens: init at 6.4.5
Date: Mon, 09 Jan 2023 04:55:13 +0000
Message-ID: <209778.rc1064284392@nixpkgs.nixlore.dev>
In-Reply-To: <209778.rc1064235923@nixpkgs.nixlore.dev>
References: <209778@nixpkgs.nixlore.dev> <209778.rc1064235923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209778#discussion_r1064284392
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openlens/default.nix b/pkgs/applications/networking/cluster/openlens/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +        --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';
> +
> +  meta = with lib; {
> +    description = "The Kubernetes IDE";
> +    homepage = "https://github.com/MuhammedKalkan/OpenLens";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ benwbooth ];

Done. Thanks!
