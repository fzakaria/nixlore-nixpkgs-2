From: "wtay" <wtay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 13 Feb 2021 19:22:51 +0000
Message-ID: <110615.c778665664@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-778665664
X-GitHub-Login: wtay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As I understand it, a valid JSON file should work as a configuration file, but the SPA JSON parser accepts more than just well-formed JSON on purpose (to make the configuration file less cluttered?). So outputting a config file should be doable with standard tools, but we would need to port [gitlab.freedesktop.org/pipewire/pipewire/-/blob/master/spa/include/spa/utils/json.h](https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/master/spa/include/spa/utils/json.h) to Nix (or have an update script that preprocesses stuff) be able to parse the sample config files.
> 
> There you go: https://github.com/nix-community/pipewire-to-json

There is now also a canonical converter in PipeWire: https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/3c9996aa781c3cf3623547dbddad4772196ae391
