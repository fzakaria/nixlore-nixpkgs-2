From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeDesktopItem files aren't executable
Date: Sun, 26 Dec 2021 08:57:55 +0000
Message-ID: <152059.c1001131540@nixpkgs.nixlore.dev>
In-Reply-To: <152059@nixpkgs.nixlore.dev>
References: <152059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152059#issuecomment-1001131540
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making desktop files executable sound like a good idea indeed, the 
special case where deskop files owned by root are alowed to be run 
anyway is a hack, IMO. I'm not a desktop file master, but I'd welcome a 
fix that makes them executable (add the +x mod).

On Sat, Dec 25 2021 at 12:51:55 -0800, nixos-discourse 
***@***.***> wrote:
> This issue has been mentioned on NixOS Discourse. There might be 
> relevant details there:
> 
> https://discourse.nixos.org/t/making-xdg-open-more-resilient/16777/2
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android.
> You are receiving this because you were mentioned.Message ID: 
> ***@***.***>
>
