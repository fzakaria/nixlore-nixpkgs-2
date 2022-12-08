From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv regression: vaapi hwdec disabled with vo=gpu|gpu-next
Date: Thu, 08 Dec 2022 16:11:36 +0000
Message-ID: <205139.c1342960993@nixpkgs.nixlore.dev>
In-Reply-To: <205139@nixpkgs.nixlore.dev>
References: <205139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205139#issuecomment-1342960993
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reporting back on the issue, it seems that forcing the vulkan driver to radv (AMD_VULKAN_ICD="RADV") instead of amdvlk fixes the issue. Closing as it is unrelated to the packaging of mpv in nixpkgs.
Sorry for wasting your time :S
