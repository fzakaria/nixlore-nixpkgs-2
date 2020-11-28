From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Sat, 28 Nov 2020 02:57:16 +0000
Message-ID: <105195.rc531826117@nixpkgs.nixlore.dev>
In-Reply-To: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r531826117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "AirVPN GUI Client";
> +    longDescription = ''
> +        Eddie - OpenVPN GUI, A VPN based on OpenVPN and operated by activists and hacktivists in defence of net neutrality, privacy and against censorship.
> +    '';
> +    homepage = "https://airvpn.org/";
> +    changelog = "https://github.com/AirVPN/Eddie/compare/2.18.9...master";

```suggestion
    changelog = "https://github.com/AirVPN/Eddie/releases";
```
