From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Tue, 20 Jun 2023 08:01:44 +0000
Message-ID: <238025.c1598304029@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1598304029
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce using that commit 

```
git checkout f891c1c65e31a7ebebb57cbedb3a63d0012146c1
nix-build -A firefox
./result/bin/firefox https://webbrowsertools.com/timezone
```


![image](https://github.com/NixOS/nixpkgs/assets/12160/aa412503-dfde-4193-a5ef-5e44367ac68d)
