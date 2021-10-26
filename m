From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Tue, 26 Oct 2021 17:10:03 +0000
Message-ID: <142882.c952141177@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-952141177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think running GNOME Shell using anything else but GDM is 
supported. You could probably go the other way around and launch Sway 
using GDM.

On Tue, Oct 26 2021 at 09:23:31 -0700, Antonin Peronnet 
***@***.***> wrote:
> I don't understand:
> 
> with lightdm, gnome start on Xorg and I can't make it work on wayland 
> with gdm, everything works well (wayland, Xwayland ...) but I have no 
> idea what he is doing. manually, I can start gnome-shell or 
> gnome-session on wayland but Xwayland will not work (gimp doesn't 
> create a window for exemple)
> What is the right way to start gnome (with Xwayland) without using a 
> display manager ?
>  (I would like to chose between gnome and sway at boot, and I tried 
> to do it in a DM)
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android.
>
