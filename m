From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadsfu: init at 0.14.1
Date: Mon, 20 Dec 2021 08:28:25 +0000
Message-ID: <151121.rc772164246@nixpkgs.nixlore.dev>
In-Reply-To: <151121.patch.62c666194e37@nixpkgs.nixlore.dev>
References: <151121@nixpkgs.nixlore.dev> <151121.patch.62c666194e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151121#discussion_r772164246
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/deadsfu/default.nix b/pkgs/servers/deadsfu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-aItx31AcLP8cmim1UQO6Gmm14YIT4mZQBM3Qmo9Y8zE=";
> +  # Seems broken in upstream.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Dead-simple WebRTC broadcasting. From the browser, or your application. Cloud-native and scalable. ";

Most users don't care about upstream's marketing blabla.

```suggestion
    description = "WebRTC broadcasting and video transmission tool";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
