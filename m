From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: init at 2.4.1
Date: Thu, 14 Jul 2022 07:01:17 +0000
Message-ID: <181361.c1184071387@nixpkgs.nixlore.dev>
In-Reply-To: <181361@nixpkgs.nixlore.dev>
References: <181361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181361#issuecomment-1184071387
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one small thing: the `keyd-application-mapper` script hardcodes the python path:
```
bash: /home/bogdb/.nix-profile/bin/keyd-application-mapper: /usr/bin/python3: bad interpreter: No such file or directory
```
