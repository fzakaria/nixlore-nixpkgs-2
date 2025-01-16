From: "sigboe" <sigboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 16 Jan 2025 09:47:31 +0000
Message-ID: <225743.c2595041108@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2595041108
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Is this working in NixOS if you have a supported camera/gluelogic?

deGoede's blog post explains possibly why I haven't been able to get the upstream drivers to work in Arch Linux, as it seams the glue logic for my laptop might not be working. I got the out of tree drivers to work on Arch linux with lts kernel and older kernels, and i've gotten out of tree drivers to work on NixOS 24.05, but I have not gotten the camera to work at all on NixOS 24.11

But has anyone gotten the upstreamed drivers to work on 24.11? like without v4l2-relayd?
