From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-userdbd: add option to enable
Date: Mon, 11 Jul 2022 11:37:59 +0000
Message-ID: <180952.c1180302838@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1180302838
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit tempted to ship `pam_sduserdb` in NixOS proper now and use NSCD just for DNS.  I think it would solve a lot of our issues we've had with nscd, dynamic users and service restarts...  (CC @flokli )
