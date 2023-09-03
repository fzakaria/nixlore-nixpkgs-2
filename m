From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Sun, 03 Sep 2023 21:16:48 +0000
Message-ID: <253113.rc1314317829@nixpkgs.nixlore.dev>
In-Reply-To: <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314317829
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      "s|Exec=/opt/TickTick/ticktick|Exec=$out/bin/${final.pname}|" \
> +      "$out/share/applications/${final.pname}.desktop"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A powerful to-do & task management app with seamless cloud synchronization across all your devices.";

```suggestion
    description = "A powerful to-do & task management app with seamless cloud synchronization across all your devices";
```
