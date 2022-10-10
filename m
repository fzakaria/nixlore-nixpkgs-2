From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Mon, 10 Oct 2022 13:20:19 +0000
Message-ID: <192285.rc991281207@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r991281207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,136 @@
> [...]
> +$ sudo -u akkoma RELEASE_COOKIE=/run/akkoma/COOKIE \
> +pleroma_ctl user new <nickname> <email> --admin --moderator --password <password>
> +```
> +
> +## Proxy configuration {#modules-services-akkoma-proxy-configuration}
> +
> +Although it is possible to expose Akkoma directly, it is common practice to operate it behind an
> +HTTP reverse proxy such as HAProxy or nginx.

```suggestion
Although it is possible to expose Akkoma directly, it is common practice to operate it behind an
HTTP reverse proxy such as nginx.
```
We do not have good support haproxy.
