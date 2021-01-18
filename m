From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount NFSv4 folders in TCP mode over IPv6.
Date: Mon, 18 Jan 2021 04:15:58 +0000
Message-ID: <109693.c761968331@nixpkgs.nixlore.dev>
In-Reply-To: <109693@nixpkgs.nixlore.dev>
References: <109693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109693#issuecomment-761968331
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out I needed to use `tcp6` instead of `tcp` for IPv6 :man_facepalming:.
