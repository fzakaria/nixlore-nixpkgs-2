From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 04 Jan 2021 17:58:00 +0000
Message-ID: <107323.c754123052@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-754123052
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth it seems I didn't read the changes here as carefully as I should have. I believe I understand what is going on now :laughing: 

The sysadmin can specify `configPath` as `/run/keys/vault.hcl` and nothing ends up being written to the nix store... instead `nixops` would end up writing the contents of the file to the target machine, including secrets, entirely without any compromise. Right? This is really smart... :bulb:

Thanks for your patience with me, and thanks for making a PR with something so cool in it!
