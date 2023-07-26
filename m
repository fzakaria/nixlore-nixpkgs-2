From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnz: init at 5.1.2
Date: Wed, 26 Jul 2023 16:04:31 +0000
Message-ID: <245540.rc1275192551@nixpkgs.nixlore.dev>
In-Reply-To: <245540.r1548107877@nixpkgs.nixlore.dev>
References: <245540@nixpkgs.nixlore.dev> <245540.r1548107877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245540#discussion_r1275192551
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnz/default.nix b/pkgs/tools/security/vulnz/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    description = "CLI to work with various vulnerability data-sources";
> +    longDescription = ''
> +      The Open Vulnerability Project is a collection of Java libraries and a
> +      CLI to work with various vulnerability data-sources (NVD, GitHub Security
> +      Advisories, CISA Known Exploited Vulnerablity Catalog, FIRST Exploit
> +      Prediction Scoring System (EPSS), etc.).
> +    '';
> +    sourceProvenance = with sourceTypes; [

```suggestion
    sourceProvenance = with lib.sourceTypes; [
```
