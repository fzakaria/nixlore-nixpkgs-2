From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn: init at 0.72.1
Date: Sun, 21 Aug 2022 17:56:27 +0000
Message-ID: <187614.rc950880206@nixpkgs.nixlore.dev>
In-Reply-To: <187614.patch.87f8b1d685fe@nixpkgs.nixlore.dev>
References: <187614@nixpkgs.nixlore.dev> <187614.patch.87f8b1d685fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187614#discussion_r950880206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/asn/default.nix b/pkgs/applications/networking/asn/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    wrapProgram $out/bin/asn \
> +      --prefix PATH : "${lib.makeBinPath [ curl whois bind mtr jq ipcalc grepcidr nmap aha ]}"
> +  '';
> +
> +  meta = {
> +    description = "OSINT command line tool for investigating network data"
> +    longDescription = ''
> +      ASN / RPKI validity / BGP stats / IPv4v6 / Prefix / URL / ASPath / Organization / IP reputation / IP geolocation / IP fingerprinting / Network recon / lookup API server / Web traceroute server

Please split this along multiple lines.
