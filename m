From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support onewire component
Date: Sun, 13 Feb 2022 21:46:26 +0000
Message-ID: <159906.rc805419680@nixpkgs.nixlore.dev>
In-Reply-To: <159906.patch.3066715a5afc@nixpkgs.nixlore.dev>
References: <159906@nixpkgs.nixlore.dev> <159906.patch.3066715a5afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159906#discussion_r805419680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pi1wire/default.nix b/pkgs/development/python-modules/pi1wire/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pythonImportsCheck = [ "pi1wire" ];
> +
> +  meta = with lib; {
> +    description = "1Wire Sensor Library for Raspberry PI";
> +    homepage = "https://github.com/ushiboy/pi1wire";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dotlambda ];

```suggestion
    maintainers = with maintainers; [ dotlambda ];
    broken = pythonAtLeast "3.10";
```
