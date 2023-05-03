From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Failed to open media device at /dev/media0: No such file or directory
Date: Wed, 03 May 2023 19:05:11 +0000
Message-ID: <229727.c1533555154@nixpkgs.nixlore.dev>
In-Reply-To: <229727@nixpkgs.nixlore.dev>
References: <229727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229727#issuecomment-1533555154
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something to try would be `services.pipewire.package = pkgs.pipewire.override { libcameraSupport = false; };`.
