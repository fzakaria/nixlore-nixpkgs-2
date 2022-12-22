From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maui-shell: init at 0.5.6
Date: Thu, 22 Dec 2022 18:19:07 +0000
Message-ID: <205800.rc1055736005@nixpkgs.nixlore.dev>
In-Reply-To: <205800.patch.0d48f4092151@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev> <205800.patch.0d48f4092151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800#discussion_r1055736005
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maui-core/default.nix b/pkgs/development/libraries/maui-core/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    libcanberra
> +    pulseaudio
> +  ];
> +
> +  meta = with lib; {
> +    description = "Core libraries to manage the desktop to be shared between Maui Settings and Cask";
> +    homepage = "https://github.com/Nitrux/maui-core";
> +    # Missing license information https://github.com/Nitrux/maui-core/issues/1

There is some: https://github.com/Nitrux/maui-core/search?q=SPDX-License-Identifier
