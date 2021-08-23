From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-fastly-exporter: init at v6.1.0
Date: Mon, 23 Aug 2021 14:24:04 +0000
Message-ID: <133726.rc694019961@nixpkgs.nixlore.dev>
In-Reply-To: <133726.patch.2f669293bfb9@nixpkgs.nixlore.dev>
References: <133726@nixpkgs.nixlore.dev> <133726.patch.2f669293bfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133726#discussion_r694019961
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/fastly-exporter.nix b/pkgs/servers/monitoring/prometheus/fastly-exporter.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1w9asky8h8l5gc0c6cv89m38qw50hyhma8qbsw3zirplhk9mb3r2";
> +  meta = with lib; {
> +    description = "Prometheus exporter for the Fastly Real-time Analytics API";
> +    homepage = "https://github.com/peterbourgon/fastly-exporter";
> +    license = licenses.asl20;
> +    maintainers = [ teams.deshaw.members ];

I think this is needed, since members is a list:

```suggestion
    maintainers = teams.deshaw.members;
```
