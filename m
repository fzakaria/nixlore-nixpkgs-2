From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: remove upstream deprecated syncPasswordsByPam option
Date: Sun, 04 Oct 2020 18:43:52 +0000
Message-ID: <96672.c703298129@nixpkgs.nixlore.dev>
In-Reply-To: <96672@nixpkgs.nixlore.dev>
References: <96672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96672#issuecomment-703298129
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You missed a section
```
      ${optionalString config.services.samba.syncPasswordsByPam
        "mr ${pkgs.samba}/lib/security/pam_smbpass.so,"}
```
