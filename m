From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Sat, 02 Nov 2024 13:55:43 +0000
Message-ID: <259584.rc1826573572@nixpkgs.nixlore.dev>
In-Reply-To: <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1826573572
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ghostop14/sparrow-wifi";
> +    description = "Next-Gen GUI-based WiFi and Bluetooth Analyzer for Linux";
> +    mainProgram = "sparrow-wifi";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ dsuetin ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    homepage = "https://github.com/ghostop14/sparrow-wifi";
    description = "Next-Gen GUI-based WiFi and Bluetooth Analyzer for Linux";
    mainProgram = "sparrow-wifi";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ dsuetin ];
    platforms = lib.platforms.linux;
```
