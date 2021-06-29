From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Tue, 29 Jun 2021 18:21:17 +0000
Message-ID: <128262.rc660860828@nixpkgs.nixlore.dev>
In-Reply-To: <128262.patch.baef5fe2a14b@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev> <128262.patch.baef5fe2a14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#discussion_r660860828
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      done
> +    '';
> +
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    homepage = "https://docs.aws.amazon.com/vpn/latest/clientvpn-user/client-vpn-user-what-is.html";
> +    description = "Managed client-based VPN service";

maybe change it to something more distinct? 

```suggestion
    description = "AWS Client VPN";
```
