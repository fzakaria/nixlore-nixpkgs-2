From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Wed, 26 Jan 2022 15:15:27 +0000
Message-ID: <135841.c1022296856@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-1022296856
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz thanks for guiding me so far. I did not succeeded in having a working build from source. The resulted `tccd` binary gives segmentation fault.
> But I installed the deb packages provided by tuxedo for Ubuntu 20.04 on my Ubuntu 22.04 live usb.
> 
> The conclusion is that there is fan control support, and none of the features are unsupported. As I mentioned previously in NixOS there were certain parts of the application that printed "This feature is unsupported". In Ubuntu everything was supported.

Did you reboot after activating the module on NixOS? The module also loads a kernel module that is required for fan control etc.
