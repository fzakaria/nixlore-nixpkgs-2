From: "IGI-111" <IGI-111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration not working on chromium based browsers
Date: Tue, 06 May 2025 05:37:06 +0000
Message-ID: <249152.c2853333486@nixpkgs.nixlore.dev>
In-Reply-To: <249152@nixpkgs.nixlore.dev>
References: <249152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249152#issuecomment-2853333486
X-GitHub-Login: IGI-111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue on Brave running on Unstable NixOS with Wayland (Hyprland), and running:

```
VK_LOADER_DEBUG=driver \
VK_ADD_DRIVER_FILES=/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json \
brave --enable-features=VaapiVideoDecoder,VaapiIgnoreDriverChecks,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE
```
does seem to bring back hardware acceleration.
