From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Thu, 27 Jan 2022 15:08:24 +0000
Message-ID: <156974.c1023310079@nixpkgs.nixlore.dev>
In-Reply-To: <156974@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#issuecomment-1023310079
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to apply only to pam, right? kscreenlocker seems to use pam lib, and have no direct reference to `unix_chkpwd`, so this may work for it, but I'm not sure if this binary is used somewhere else. Maybe just reverting to the symlink hack would be more future-proof?
