From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-videobridge: refactor broken `apis` option to `colibriRestApi`
Date: Sun, 21 May 2023 13:32:21 +0000
Message-ID: <232534.rc1199767553@nixpkgs.nixlore.dev>
In-Reply-To: <232534.rc1199758396@nixpkgs.nixlore.dev>
References: <232534@nixpkgs.nixlore.dev> <232534.rc1199758396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232534#discussion_r1199767553
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -557,6 +557,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `make-disk-image` handles `contents` arguments that are directories better, fixing a bug where it used to put them in a subdirectory of the intended `target`.
>  
> +- The option `services.jitsi-videobridge.apis` has been renamed to `colibriRestApi` and turned into a boolean. Setting it to `true` will enable the private rest API, useful for monitoring using `services.prometheus.exporters.jitsi.enable`. Learn more about the API: "[The COLIBRI control interface (/colibri/)](https://github.com/jitsi/jitsi-videobridge/blob/9eefa65d62030e8733ed9c9cff999a8e310dd7ad/doc/rest.md)".

Sure, just wanted to ensure the link does work in the future.
