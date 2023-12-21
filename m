From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Thu, 21 Dec 2023 11:00:34 +0000
Message-ID: <255185.rc1433917560@nixpkgs.nixlore.dev>
In-Reply-To: <255185@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1433917560
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,207 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "Bundled QT4 libraries for the J-Link Software and Documentation pack";
> +      homepage = "https://www.segger.com/downloads/jlink/#J-LinkSoftwareAndDocumentationPack";
> +      license = licenses.lgpl21;
> +      maintainers = with maintainers; [ stargate01 ];
> +      knownVulnerabilities = [
> +        "This bundled version of Qt 4 has reached its end of life after 2015. See https://github.com/NixOS/nixpkgs/pull/174634."

```suggestion
        "This bundled version of Qt 4 has reached its end of life after 2015. See https://github.com/NixOS/nixpkgs/pull/174634"
```

I would also add all relevant CVEs in here: https://www.cvedetails.com/vulnerability-list/vendor_id-6363/product_id-10758/version_id-660427/QT-QT-4.8.0.html.
