From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Sun, 05 Feb 2023 19:03:19 +0000
Message-ID: <214799.c1418239956@nixpkgs.nixlore.dev>
In-Reply-To: <214799@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#issuecomment-1418239956
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with `cudaSupport` enabled produces this warning, and `nvenc` cannot be used. 
```
WARNING: Could not find the Vulkan loader 'libvulkan.so.1' on this system.
         Attempting to load the NVIDIA Vulkan ICD...
         (This warning is non-fatal and can be suppressed with
         the NVFBC_NO_WARNING=1 environment variable.)
```
