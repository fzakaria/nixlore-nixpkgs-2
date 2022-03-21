From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA v495.x driver spamming dbus-messages
Date: Mon, 21 Mar 2022 12:23:41 +0000
Message-ID: <163294.c1073828290@nixpkgs.nixlore.dev>
In-Reply-To: <163294@nixpkgs.nixlore.dev>
References: <163294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163294#issuecomment-1073828290
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issues here, but the log only spamming when I play music (from YT Music) via my earphone with chromium.
My journal log spamming like this:

`Mar 21 20:20:59 NixOS-RoT dbus-daemon[4100]: [system] Rejected: destination has a full message queue, 0 matched rules; type="error", sender="(unset)" ((bus)) interface="(unset)" member="(unset)" error name="org.freedesktop.DBus.Error.ServiceUnknown" requested_reply="1" destination=":1.114" (uid=1000 pid=7339 comm="/nix/store/s6lxd06ncgnzncyc1zmb3knyfxz5jx6h-chromi" label="kernel")`

Update: I switched to 510 beta driver, it fixes for me well.
`hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;`
