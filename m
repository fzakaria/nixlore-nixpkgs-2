From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-userdbd: add option to enable
Date: Mon, 11 Jul 2022 11:31:22 +0000
Message-ID: <180952.c1180295817@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1180295817
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pam_sduserdb is an account module - it handles things like "is this account enabled?"

Thanks gotcha. It seems the account module that systemd ships is `systemd-home` but that only deals with user records in the home folder; not generic user records. Bit surprising to me!
