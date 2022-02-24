From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Thu, 24 Feb 2022 20:29:27 +0000
Message-ID: <159964.c1050235641@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-1050235641
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   security.pam.loginLimits = [
>     {
>       domain = "*";
>       type = "-";
>       item = "nofile";
>       value = "9192";
>     }
>   ];
> ```
> 
> worked for me `-n: file descriptors 9192`

What channel are you using?
