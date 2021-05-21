From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revert #85073 & #85073
Date: Fri, 21 May 2021 15:06:34 +0000
Message-ID: <123889.c846018669@nixpkgs.nixlore.dev>
In-Reply-To: <123889@nixpkgs.nixlore.dev>
References: <123889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123889#issuecomment-846018669
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False alarm, the impact is pretty limited and only includes people with existing `sys/fs/pstore`. The fix is:
```bash
sudo umount /sys/fs/pstore
sudo nixos-rebuild switch
```
