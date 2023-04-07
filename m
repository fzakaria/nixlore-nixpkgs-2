From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends: fails to find any scanners
Date: Fri, 07 Apr 2023 22:10:58 +0000
Message-ID: <224569.c1500688696@nixpkgs.nixlore.dev>
In-Reply-To: <224569@nixpkgs.nixlore.dev>
References: <224569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224569#issuecomment-1500688696
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sane is actually not loading any plugins anymore: running LD_DEBUG=files scanimage -L  does not show messages like
```
    813331:	file=/etc/sane-libs/libsane-canon.so.1 [0];  dynamically loaded by /nix/store/fvxr6brg9bhdi4k5x71f7kr9qsg8ipxg-sane-backends-1.0.32/lib/libsane.so.1 [0]
```
