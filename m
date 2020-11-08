From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.bme680: init at 1.0.5
Date: Sun, 08 Nov 2020 13:52:49 +0000
Message-ID: <103119.rc519405498@nixpkgs.nixlore.dev>
In-Reply-To: <103119.patch.105dd1dfaef4@nixpkgs.nixlore.dev>
References: <103119@nixpkgs.nixlore.dev> <103119.patch.105dd1dfaef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103119#discussion_r519405498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bme680/default.nix b/pkgs/development/python-modules/bme680/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "bme680" ];
> +
> +  meta = with lib; {
> +    description = "Python library for driving the Pimoroni BME680 Breakout";
> +    homepage = "https://github.com/pimoroni/bme680-python";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.mic92 ];

```suggestion
    maintainers = with maintainers; [ mic92 ];
```
