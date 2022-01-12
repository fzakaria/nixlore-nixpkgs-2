From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support pluggable ethernet devices (avoid "Timed out while waiting for device")
Date: Wed, 12 Jan 2022 14:09:42 +0000
Message-ID: <154737.c1011083120@nixpkgs.nixlore.dev>
In-Reply-To: <154737@nixpkgs.nixlore.dev>
References: <154737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154737#issuecomment-1011083120
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If don't think the `networking.interfaces` or `networking.dhcpcd` modules are  setting a dependecy on the network devices: if they do I can't find where in Nixpkgs. I guess you've configured some other software that does (`networking.supplicant` or `networking.wireless`, maybe?).
Can you tell me what does this say?
```
systemctl list-dependencies --reverse sys-subsystem-net-devices-enp0s13f0u1u4.device 
```
