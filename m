From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Mon, 04 Jul 2022 14:27:42 +0000
Message-ID: <177735.c1173884118@nixpkgs.nixlore.dev>
In-Reply-To: <177735@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#issuecomment-1173884118
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `action` folder/module is missing in the compiled baserow module:
```
lsd: /nix/store/hzqxanxk534nyx3gvlan7md5iakny1s8-python3.9-baserow-1.10.1/lib/python3.9/site-packages/baserow/contrib/database/action: No such file or directory (os error 2).
```
