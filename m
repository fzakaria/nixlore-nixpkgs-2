From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm is unconditionally installed, even when the boot.initrd.services.swraid.enable is set to false
Date: Tue, 28 Feb 2023 23:31:33 +0000
Message-ID: <215642.c1449085472@nixpkgs.nixlore.dev>
In-Reply-To: <215642@nixpkgs.nixlore.dev>
References: <215642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215642#issuecomment-1449085472
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir systemd does not depend on `mdadm` to my knowledge. There are no library dependencies, nor any unit files that reference the binary. `mdadm` provides it's own unit files when installed. So I believe it should be safe to nuke. I am happy to open up a PR and perform whatever testing is necessary.
