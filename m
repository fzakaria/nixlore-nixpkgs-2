From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godns: init at 2.5
Date: Thu, 07 Oct 2021 11:35:06 +0000
Message-ID: <140827.rc724095050@nixpkgs.nixlore.dev>
In-Reply-To: <140827.patch.bd47be3c8653@nixpkgs.nixlore.dev>
References: <140827@nixpkgs.nixlore.dev> <140827.patch.bd47be3c8653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140827#discussion_r724095050
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/godns/default.nix b/pkgs/tools/networking/godns/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  ldflags = [ "-X main.Version=${version}" ];
> +
> +  meta = with lib; {
> +    description = "A dynamic DNS client tool supports AliDNS, Cloudflare, Google Domains, DNSPod, HE.net & DuckDNS & DreamHost, etc";
> +    homepage = "https://github.com/TimothyYe/godns";
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [ yinfeng ];

Nit:

```suggestion
    maintainers = with maintainers; [ yinfeng ];
```
