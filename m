From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Mon, 15 Feb 2021 14:40:16 +0000
Message-ID: <113093.c779264062@nixpkgs.nixlore.dev>
In-Reply-To: <113093@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#issuecomment-779264062
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I think is missing @Mic92 is `hardeningDisable = [ "pic" "format" ];` going to test here locally if that was a factor. Certainly doesn't prevent it from being installed. But it was listed as needed in the kernel section.
