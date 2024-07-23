From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Tue, 23 Jul 2024 10:06:19 +0000
Message-ID: <115044.c2244792041@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-2244792041
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`security.pam.services.sshd.googleAuthenticator.enable` still doesn't work as expected. `security.pam.services.sshd.text` workaround works for me, even with `PermitRootLogin="no"`.
