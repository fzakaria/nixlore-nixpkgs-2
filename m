From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emote: init at 2.0.0
Date: Sun, 15 Aug 2021 02:28:10 +0000
Message-ID: <134096.rc689018123@nixpkgs.nixlore.dev>
In-Reply-To: <134096.patch.20f1be7ab7b3@nixpkgs.nixlore.dev>
References: <134096@nixpkgs.nixlore.dev> <134096.patch.20f1be7ab7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134096#discussion_r689018123
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/emote/default.nix b/pkgs/tools/inputmethods/emote/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A modern emoji picker for Linux";
> +    homepage = "https://github.com/tom-james-watson/emote";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

https://github.com/tom-james-watson/Emote/blob/cf967ba3576f054884de9b414b25e4f5c4939dac/snap/snapcraft.yaml#L3
