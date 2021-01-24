From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Sun, 24 Jan 2021 21:37:31 +0000
Message-ID: <110473.c766436642@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-766436642
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mjlbach I'm having the same problem when using KDE over X11 in Arch. If I use KDE over Wayland this problem doesn't happen, even if I remove .Xauthority file. My xauth and display:
> 
> ```
> $ xauth list
> archo/unix:0  MIT-MAGIC-COOKIE-1  xxxxxxxxxxxxxxxxxxxxxxxxx
> 
> $ echo $DISPLAY 
> :0
> ```

Yeah, it's an upstream issue. You can follow it here: https://github.com/containers/toolbox/issues
