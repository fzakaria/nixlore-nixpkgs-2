From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.10.1 -> 5.10.5
Date: Sat, 09 Jan 2021 17:28:23 +0000
Message-ID: <108688.c757339373@nixpkgs.nixlore.dev>
In-Reply-To: <108688@nixpkgs.nixlore.dev>
References: <108688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108688#issuecomment-757339373
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compared the lists and these modules are not in the list of current `linuxPackages_latest` module failures:

- amdgpu-pro
- ati_drivers_x11
- mwprocapture
- nvidia_x11_legacy340
- nvidia_x11_legacy390

Could you double-check if they built before the update?
