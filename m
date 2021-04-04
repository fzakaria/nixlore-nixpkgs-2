From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 04 Apr 2021 13:30:16 +0000
Message-ID: <102547.c813033489@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-813033489
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thank you all for doing this work. A large part of why I switched to nixos was specifically so I could fearlessly experiment with my audio setup so I will be following this carefully.

- **How to enable logging**:

    ```nix
    # see https://docs.pipewire.org/#Logging for documentation on log levels
    services.pipewire.config.pipewire."context.properties.log.level" = 5;
    ```

- I noticed that a couple issues (`i3status-rust` reported the wrong output's volume, volume control did not correspond to the correct output) were fixed when I removed `sound.enable = true`. **Update**: I still have issues when I switch devices, so this may not have fixed it.

- Finally, if anyone reading uses a DAC+Amp (e.g. a Chord Mojo), I'd appreciate a link to your config :)
