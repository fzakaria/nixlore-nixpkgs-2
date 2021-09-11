From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Sat, 11 Sep 2021 13:29:02 +0000
Message-ID: <137133.rc706613246@nixpkgs.nixlore.dev>
In-Reply-To: <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r706613246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    - Creating Wifi hotspot:
> +      - Channel selecting
> +      - Choose encryptions: WPA2/WPA, WPA2, WPA, No encryption
> +      - Create AP on the same interface you are getting Internet (require same channel)
> +    - Transparent proxy (redsocks)
> +    - DNS proxy
> +    - Compatible with NetworkManager (automatically set interface as unmanaged)
> +    '';

```suggestion
      Features:

      - Create a NATed sub-network
      - Provide Internet
      - DHCP server and RA
      - DNS server
      - IPv6 (behind NATed LAN, like IPv4)
      - Creating Wifi hotspot:
        - Channel selecting
        - Choose encryptions: WPA2/WPA, WPA2, WPA, No encryption
        - Create AP on the same interface you are getting Internet (require same channel)
      - Transparent proxy (redsocks)
      - DNS proxy
      - Compatible with NetworkManager (automatically set interface as unmanaged)
    '';
```
