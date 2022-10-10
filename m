From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Mon, 10 Oct 2022 13:36:18 +0000
Message-ID: <192285.rc991297213@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r991297213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,136 @@
> [...]
> +### Distributed deployment {#modules-services-akkoma-distributed-deployment}
> +
> +Being an Elixir application, Akkoma can be deployed in a
> +[distributed](https://www.erlang.org/doc/reference_manual/distributed.html) fashion.
> +
> +This requires setting {option}`services.akkoma.dist.address` and
> +{option}`services.akkoma.dist.cookie`. The specifics depend strongly on the deployment environment
> +and are outside of the scope of this configuration guide.

```suggestion
Being an Elixir application, Akkoma can be deployed in a distributed fashion.

This requires setting {option}`services.akkoma.dist.address` and
{option}`services.akkoma.dist.cookie`. The specifics strongly depend on the deployment environment. For more information please visit the [erlang documentation](https://www.erlang.org/doc/reference_manual/distributed.html) about it. 
```
