From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alias: remove deprecations from 2020/2021
Date: Fri, 03 Jun 2022 13:56:21 +0000
Message-ID: <176108.rc888969900@nixpkgs.nixlore.dev>
In-Reply-To: <176108.patch.901083eb3e3a@nixpkgs.nixlore.dev>
References: <176108@nixpkgs.nixlore.dev> <176108.patch.901083eb3e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176108#discussion_r888969900
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1104,19 +1021,15 @@ mapAliases ({
> [...]
> -  prometheus-cups-exporter = throw "outdated and broken by design; removed by developer"; # Added 2021-03-16
>    prometheus-dmarc-exporter = dmarc-metrics-exporter; # added 2022-05-31
>    prometheus-mesos-exporter = throw "prometheus-mesos-exporter is deprecated and archived by upstream"; # Added 2022-04-05
>    proxytunnel = throw "proxytunnel has been removed from nixpkgs, because it has not been update upstream since it was added to nixpkgs in 2008 and has therefore bitrotted."; # added 2021-12-15
>    pulseaudio-hsphfpd = throw "pulseaudio-hsphfpd upstream has been abandoned"; # Added 2022-03-23
>    pulseaudio-modules-bt = throw "pulseaudio-modules-bt has been abandoned, and is superseded by pulseaudio's native bt functionality"; # Added 2022-04-01
>    pulseaudioLight = throw "'pulseaudioLight' has been renamed to/replaced by 'pulseaudio'"; # Converted to throw 2022-02-22
> -  pulseeffects = throw "Use pulseeffects-legacy if you use PulseAudio and easyeffects if you use PipeWire"; # Added 2021-02-13

I think we should keep this release. This is not a deprecation and it is more to inform the users so they don't make mistakes.
