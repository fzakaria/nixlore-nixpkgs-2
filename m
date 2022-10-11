From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK_THEME is not set by plasma wayland
Date: Tue, 11 Oct 2022 08:55:23 +0000
Message-ID: <155292.c1274343624@nixpkgs.nixlore.dev>
In-Reply-To: <155292@nixpkgs.nixlore.dev>
References: <155292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155292#issuecomment-1274343624
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 30/06/22 17:04, SuperSamus ***@***.***> wrote:
>     Another troubleshoot point would be deleting files in .configh/gtk
> 
> Tried it. No luck.
> 
>     Firefox is under wayland without problems.I do not know how to check
>     for other apps
> 
> An easy way to check it is by using |xeyes|: if you focus on the window 
> and the eyes still follow the cursor, then that window is using 
> XWayland. If the eyes are not following the window after you focus on 
> it, then it's in pure Wayland.
With your test I've checked and gtk apps run under wayland
