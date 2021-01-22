From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Includes the necessary patches for the build in the 5.10 kernel
Date: Fri, 22 Jan 2021 19:58:19 +0000
Message-ID: <108285.c765650723@nixpkgs.nixlore.dev>
In-Reply-To: <108285@nixpkgs.nixlore.dev>
References: <108285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108285#issuecomment-765650723
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the easy way but `update.sh` is not working for me, with the error:

```
++ cut -f1 '-d '
++ grep -w '*VBoxGuestAdditions_6.1.18.iso'
+ guestAdditionsShaSum=904432eb331d7ae517afaa4e4304e6492b7947b46ecb8267de7ef792c4921b4c
++ nixFile virtualbox
++ sed -re 's/^"(.*):[0-9]+"$/\1/'
++ nix-instantiate --eval --strict -A virtualbox.meta.position
error: cannot auto-call a function that has an argument without a default value ('config')
+ virtualboxNixFile=
```

I will try to update by hand.
