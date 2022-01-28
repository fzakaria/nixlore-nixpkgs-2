From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Fri, 28 Jan 2022 08:27:10 +0000
Message-ID: <156974.c1023990241@nixpkgs.nixlore.dev>
In-Reply-To: <156974@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#issuecomment-1023990241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May just be me being selfish, but I agree. Would be nice to not have to `pkill -f swaylock` every time I lock my computer ^^;

loginctl unlock-sessions should do it.
