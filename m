From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Thu, 04 Apr 2024 08:37:17 +0000
Message-ID: <246835.c2036543842@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-2036543842
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

Also mentioned this in the initial issue post;

"Commenting the boot.initrd.secrets config makes build-vm work again, but causes issues on the system after kernel upgrade."

My system did not boot anymore after a kernel upgrade with this secret part commented.

So the question remains, did the 23.05 installer placed/define my secret wrongly and is there not other way to fix this than re-installing with a fixed installer.
