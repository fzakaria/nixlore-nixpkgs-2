From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpcheck: init at 1.9
Date: Mon, 21 Jun 2021 12:55:38 +0000
Message-ID: <127655.rc655351471@nixpkgs.nixlore.dev>
In-Reply-To: <127655.patch.7ad795da1839@nixpkgs.nixlore.dev>
References: <127655@nixpkgs.nixlore.dev> <127655.patch.7ad795da1839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127655#discussion_r655351471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/snmpcheck/default.nix b/pkgs/tools/networking/snmpcheck/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace "$out/bin/snmp-check" \
> +      --replace "#!/usr/bin/env ruby" "#!${rubyEnv}/bin/ruby"
> +    chmod +x $out/bin/snmp-check
> +  '';
> +
> +  meta = with lib; {
> +    description = "SNMP enumerator";
> +    homepage = "http://www.nothink.org/codes/snmpcheck/";

```suggestion
    homepage = "https://www.nothink.org/codes/snmpcheck/";
```
