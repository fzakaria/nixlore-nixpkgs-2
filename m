From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: condition mount-pstore.service on unmounted /sys/fs/pstore
Date: Tue, 25 May 2021 20:49:43 +0000
Message-ID: <123902.c848253930@nixpkgs.nixlore.dev>
In-Reply-To: <123902@nixpkgs.nixlore.dev>
References: <123902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123902#issuecomment-848253930
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this, after upgrading to 21.05: 
```
mount[729]: mount: /sys/fs/pstore: mount point does not exist.
```

Edit: This might be because of some custom kernel config?
