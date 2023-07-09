From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:52:13 +0000
Message-ID: <224881.rc1257504913@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257504913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,51 @@
> [...]
> +
> +```
> +{
> +  services.pihole-ftl = {
> +    enable = true;
> +    adlists = [
> +      { url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
> +        comment = "Steven Black's unified adlist"; }

```suggestion
      {
        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
        comment = "Steven Black's unified adlist";
      }
```
