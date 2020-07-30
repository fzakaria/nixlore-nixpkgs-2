From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Thu, 30 Jul 2020 07:57:53 +0000
Message-ID: <94179.rc462818165@nixpkgs.nixlore.dev>
In-Reply-To: <94179.patch.9075239cb8dc@nixpkgs.nixlore.dev>
References: <94179@nixpkgs.nixlore.dev> <94179.patch.9075239cb8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179#discussion_r462818165
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    description = "Common OVF Tool";
> +    longDescription = ''
> +      COT (the Common OVF Tool) is a tool for editing Open Virtualization Format (.ovf, .ova) virtual appliances,
> +      with a focus on virtualized network appliances such as the Cisco CSR 1000V and Cisco IOS XRv platforms.
> +    '';
> +    homepage = "https://github.com/glennmatthews/cot";
> +    license = licenses.mit;
> +    maintainers = [ "evanjs" ];

```suggestion
    maintainers = with maintainers; [ evanjs ];
```
