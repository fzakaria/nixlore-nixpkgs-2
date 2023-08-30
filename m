From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroscope: init at 1.1.0
Date: Wed, 30 Aug 2023 02:04:43 +0000
Message-ID: <252205.rc1309532069@nixpkgs.nixlore.dev>
In-Reply-To: <252205.patch.d058371ab87f@nixpkgs.nixlore.dev>
References: <252205@nixpkgs.nixlore.dev> <252205.patch.d058371ab87f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252205#discussion_r1309532069
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/pyroscope/default.nix b/pkgs/servers/monitoring/pyroscope/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "cmd/pyroscope"
> +    "cmd/profilecli"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Grafana Pyroscope is an open source database that provides fast, scalable, highly available, and efficient storage and querying of profiling data.";
> +    license = licenses.agpl3;
> +    homepage = "https://grafana.com/oss/pyroscope";

I think we might as well add a `changelog`:

```suggestion
    homepage = "https://grafana.com/oss/pyroscope";
    changelog = "https://github.com/grafana/pyroscope/releases/tag/v${version}";
```
