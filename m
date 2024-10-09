From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Wed, 09 Oct 2024 18:00:01 +0000
Message-ID: <112046.c2402952552@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2402952552
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I havent had yet any problems with having FF installed via home manager.

Here the according snippet is:

```nix
    programs.firefox.nativeMessagingHosts = [ pkgs.vdhcoapp ];
```
That will lead to having the required symlinks in `~/.mozilla` (where the manual install also places the files).
So in case you are using Home Manger, and there is no other option missing, could also consider switching your FF install to Home Manager.
