From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: init at 0.5.3
Date: Sun, 05 Feb 2023 19:32:16 +0000
Message-ID: <198435.rc1096794619@nixpkgs.nixlore.dev>
In-Reply-To: <198435.patch.7c62bfae2aa6@nixpkgs.nixlore.dev>
References: <198435@nixpkgs.nixlore.dev> <198435.patch.7c62bfae2aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198435#discussion_r1096794619
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    gtk4
> +    libadwaita
> +    libsecret
> +    protobuf
> +  ];
> +
> +  meta = with lib; {
> +    description = "A unofficial Signal GTK client.";

```suggestion
    description = "An unofficial Signal GTK client";
```
