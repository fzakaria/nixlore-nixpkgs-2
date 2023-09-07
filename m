From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Thu, 07 Sep 2023 21:57:55 +0000
Message-ID: <253561.rc1319154230@nixpkgs.nixlore.dev>
In-Reply-To: <253561.rc1318430460@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.rc1318430460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1319154230
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    webkitgtk # webkit2gtk-4.0
> +    pcre # libpcre2.pc
> +  ];
> +
> +  meta = with lib; {
> +    description = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
> +    homepage = "https://github.com/juce-framework/JUCE";
> +    license = with licenses; [ isc gpl3 ];

Likely `gpl3Plus`. Upstream puts all their core modules under their ISC license and state all other modules are covered by GPL commercial license.
