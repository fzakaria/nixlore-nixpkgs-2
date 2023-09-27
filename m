From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Wed, 27 Sep 2023 15:15:56 +0000
Message-ID: <243671.c1737606703@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1737606703
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new version of the guest additions starts the resizing service as `VBoxClient --vmsvga-session`, a new service that relies on a kernel module called `vmwgfx`. This kernel module shows errors on my machine. I'm currently not sure if they are relevant:
> 
> ```
> May 28 08:42:48 devbox kernel: [drm:vmw_msg_ioctl [vmwgfx]] *ERROR* Failed to open channel.
> May 28 08:42:48 devbox kernel: [drm:vmw_msg_ioctl [vmwgfx]] *ERROR* Failed to open channel.
> ```

`vmwgfx` is VMWare's guest driver. I would be surprised if Virtual Box was using it.
