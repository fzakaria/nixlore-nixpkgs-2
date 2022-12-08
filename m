From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Thu, 08 Dec 2022 17:59:04 +0000
Message-ID: <175570.c1343093484@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1343093484
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try it on unstable branch, workstation was updated to 17.0.0 and kernel modules were update too, so it should work with newer kernels. Sadly it's still not possible to load new kernel modules without rebooting and vmware-workstation won't work without NixOS module due to hardcoded pathes.
