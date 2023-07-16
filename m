From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 14:04:04 +0000
Message-ID: <243726.rc1264690474@nixpkgs.nixlore.dev>
In-Reply-To: <243726.r1531747509@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev> <243726.r1531747509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#discussion_r1264690474
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netclient/default.nix b/pkgs/applications/networking/netclient/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install -Dm444 build/netclient.service -t $out/lib/systemd/netclient.service
> +  '';
> +
> +  meta = with lib; {
> +    description = "Automated WireGuard® Management Client";
> +    homepage = "https://netmaker.io";
> +    changelog = "https://github.com/gravitl/netclient/-/releases/v${version}";
> +    license = licenses.sspl;

wrong license, they use Apache

```suggestion
    license = licenses.asl20;
```
