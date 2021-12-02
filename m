From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_vulkan_beta: 455.46.04 -> 470.62.13
Date: Thu, 02 Dec 2021 13:35:24 +0000
Message-ID: <148274.c984633277@nixpkgs.nixlore.dev>
In-Reply-To: <148274@nixpkgs.nixlore.dev>
References: <148274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148274#issuecomment-984633277
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds those packages pass:
```
linuxPackages.nvidiaPackages.vulkan_beta
linuxPackages.nvidiaPackages.vulkan_beta.settings
linuxPackages.nvidiaPackages.vulkan_beta.persistenced
```
and because it Is just an update of a beta package, this should be good to merge
