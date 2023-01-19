From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Thu, 19 Jan 2023 21:33:52 +0000
Message-ID: <210666.c1397637583@nixpkgs.nixlore.dev>
In-Reply-To: <210666@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#issuecomment-1397637583
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @pennae for your suggestions, it was super helpful to improve the module.  Let me know if there's anything else you think I should change.

Also, I realized the `Smb` check did not work because `samba` was not in `PATH`, so I added a small check that adds it to `PATH` if there's a `Smb` check enabled.
