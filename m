From: "hexadecimal233" <hexadecimal233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Fri, 10 Jul 2026 07:18:56 +0000
Message-ID: <171136.c4932949926@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-4932949926
X-GitHub-Login: hexadecimal233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fprintd with pam isn't just ready yet and due to architectural limitations this won't be possible in the near future. your fingerprint is never your password unless it is tied to a credential stored either in hardware or your disk
