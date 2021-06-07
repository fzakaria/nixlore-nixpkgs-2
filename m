From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] nixos/wireless: make wireless.interfaces mandatory
Date: Mon, 07 Jun 2021 12:52:19 +0000
Message-ID: <125917.c855898277@nixpkgs.nixlore.dev>
In-Reply-To: <125917@nixpkgs.nixlore.dev>
References: <125917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125917#issuecomment-855898277
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On closer look I would like the original PR reverted, extended, and
reopened. I think might be a fine idea to add a list of mandatory
interfaces, but I don’t think it is such a good idea to casually remove
the feature of detecting interfaces.

On June 7, 2021, GitHub ***@***.***> wrote:
>  I’m not keen on backporting this new breaking change.
>  
>  I haven’t  looked in to this change much. To be honest I find it a
> bit
>  weird to require specifying interfaces.  I don’t necessarily know
> about
>  or want to specify the interfaces I want wireless on. Typically I
> just
>  enable “wireless” and then if I plug in a new wireless card it works
>  okay. I have similar concerns about but being and  to generally
> enable
>  dhcp, but that is another concern.
>  
>  My feeling is users in general don’t really want their boot to fail
> if
>  their network card is missing. 
>  
>  On June 6, 2021, GitHub ***@***.***> wrote:
>  > maybe we can revert this, and just make it a warning?
>  >
>  > Or add networking.wireless.enable = lib.mkForce false; suggestion
> to
>  > error.
>  >
>  > cc @grahamc <https://github.com/grahamc> curious your opinion
>  >
>  
>  —
>  You are receiving this because you were mentioned.
>  Reply to this email directly, view it on GitHub
>  <https://github.com/NixOS/nixpkgs/pull/125917#issuecomment-
> 855484906>,
>  or unsubscribe <https://github.com/notifications/unsubscribe-
>  auth/AAASXLGLC4ZD3U27C6EVUT3TRQDR3ANCNFSM46FVAICA>.
>  
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/125917#issuecomment-855893623>,
> or unsubscribe <https://github.com/notifications/unsubscribe-
> auth/AAASXLDDB56TPTRAJVL4LVLTRS5PBANCNFSM46FVAICA>.
>
