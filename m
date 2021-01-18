From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Mon, 18 Jan 2021 11:59:33 +0000
Message-ID: <91318.rc559517052@nixpkgs.nixlore.dev>
In-Reply-To: <91318.patch.20481bd027e3@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev> <91318.patch.20481bd027e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#discussion_r559517052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/doh-proxy-rust/default.nix b/pkgs/servers/dns/doh-proxy-rust/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false; # no test suite, skip useless compile step
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jedisct1/doh-server";
> +    description = "Fast, mature, secure DoH server proxy written in Rust";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ stephank ];
> +    platforms = platforms.all;

```suggestion
```
