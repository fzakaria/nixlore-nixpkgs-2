From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: oci-containers.nix should fetch latest version of a container when :latest tag is selected
Date: Mon, 11 Nov 2024 12:56:01 +0000
Message-ID: <172765.c2468116565@nixpkgs.nixlore.dev>
In-Reply-To: <172765@nixpkgs.nixlore.dev>
References: <172765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172765#issuecomment-2468116565
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I was able to start the packaged timer / service as a user-unit with:

```shell
systemctl --user enable podman-auto-update.{service,timer}
systemctl --user start podman-auto-update.timer
```

But, enabling it this way isn't as nice as having it live in your home-manager or nixos config. I'll circle back if I can get that working as well.
