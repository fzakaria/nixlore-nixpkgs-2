From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Mon, 02 Aug 2021 18:44:50 +0000
Message-ID: <132420.rc681193145@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r681193145
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    # user needs to be in the input group!
> +    install -D -m 644 ${appimageContents}/resources/rules/50-uhk60.rules $out/lib/udev/rules.d/50-uhk60.rules
> +  '';
> +
> +  meta = with lib; {
> +    description = "Agent is the configuration application of the Ultimate Hacking Keyboard.";
> +    homepage = "https://github.com/UltimateHackingKeyboard/agent";
> +    license = "custom (older version GPLv3)";

```suggestion
    license = licenses.unfreeRedistributable;
```
