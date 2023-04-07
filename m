From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.w1thermsensor: init at 2.0.0
Date: Fri, 07 Apr 2023 21:54:35 +0000
Message-ID: <225226.rc1160986504@nixpkgs.nixlore.dev>
In-Reply-To: <225226.patch.27e4ed7bc051@nixpkgs.nixlore.dev>
References: <225226@nixpkgs.nixlore.dev> <225226.patch.27e4ed7bc051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225226#discussion_r1160986504
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/w1thermsensor/default.nix b/pkgs/development/python-modules/w1thermsensor/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    longDescription = ''
> +      A Python package and CLI tool to work with w1 temperature sensors like
> +      DS1822, DS18S20 & DS18B20 on the Raspberry Pi, Beagle Bone and other
> +      devices.
> +    '';
> +    homepage = "https://github.com/timofurrer/w1thermsensor";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.quentin ];

```suggestion
    maintainers = with maintainers; [ quentin ];
```

Easier to add/remove maintainers without repeating the qualifier.
