From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.18.150 -> 1.18.181
Date: Tue, 24 Nov 2020 13:04:26 +0000
Message-ID: <104297.c732960730@nixpkgs.nixlore.dev>
In-Reply-To: <104297@nixpkgs.nixlore.dev>
References: <104297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104297#issuecomment-732960730
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got errors building awscli and had to downgrade the python package `rsa` as well. Since this awscli version seems to have a requirement on:
```
        rsa>=3.1.2,<=4.0.0; python_version=='3.4'
        rsa>=3.1.2,<=4.5.0; python_version!='3.4'
```
https://github.com/aws/aws-cli/blob/1.18.181/setup.cfg
