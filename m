From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pam: add authorizedKeysFiles option for pam_ssh_agent_auth
Date: Sun, 17 Dec 2023 15:20:53 +0000
Message-ID: <254121.c1859200445@nixpkgs.nixlore.dev>
In-Reply-To: <254121@nixpkgs.nixlore.dev>
References: <254121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254121#issuecomment-1859200445
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrvsrx I probably won't finish this PR, so I will close it. Feel free to pick up these changes in another PR.

Since `pam_ssh_agent_auth` has been unmaintained for a few years, I have switched to `pam_rssh`. I plan to get `pam_rssh` added to the NixOS options and then remove `pam_ssh_agent_auth`.
