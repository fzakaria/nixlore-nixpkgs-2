From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phlare: init at 0.3.0
Date: Sat, 17 Dec 2022 01:35:16 +0000
Message-ID: <205033.rc1051280560@nixpkgs.nixlore.dev>
In-Reply-To: <205033.patch.44f8fcf2231b@nixpkgs.nixlore.dev>
References: <205033@nixpkgs.nixlore.dev> <205033.patch.44f8fcf2231b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205033#discussion_r1051280560
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/phlare/default.nix b/pkgs/servers/monitoring/phlare/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Grafana Phlare is an open source database that provides fast, scalable, highly available, and efficient storage and querying of profiling data.";
> +    license = licenses.agpl3;
> +    homepage = "https://grafana.com/oss/phlare";
> +    maintainers = with maintainers; [ cathalmullan ];
> +    platforms = platforms.linux ++ platforms.darwin;

Isn't this `platforms.unix`?
