From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sat, 02 Dec 2023 05:01:29 +0000
Message-ID: <255185.rc1412724049@nixpkgs.nixlore.dev>
In-Reply-To: <255185.r1760780097@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.r1760780097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1412724049
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/nrfconnect/default.nix b/pkgs/tools/bluetooth/nrfconnect/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Nordic Semiconductor nRF Connect for Desktop";
> +    homepage = "https://www.nordicsemi.com/Products/Development-tools/nRF-Connect-for-desktop";
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ stargate01 ];

```suggestion
    maintainers = with maintainers; [ stargate01 ];
    mainProgram = "nrfconnect";
```
