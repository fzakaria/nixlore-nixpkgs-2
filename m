From: "Shinyzenith" <Shinyzenith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: swhkd
Date: Fri, 23 Dec 2022 15:23:55 +0000
Message-ID: <180942.c1364041535@nixpkgs.nixlore.dev>
In-Reply-To: <180942@nixpkgs.nixlore.dev>
References: <180942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180942#issuecomment-1364041535
X-GitHub-Login: Shinyzenith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Notice if swhkd doesn't work after USB devices have changed and restart the service automatically (serviceConfig.Restart = "always"?)

Currently as it stands, new devices aren't picked up due to us not polling udev. We are working with tokio-udev upstream to fix a bug which will then enable us to get proper usb hotplug functionality.
