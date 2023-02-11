From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Sat, 11 Feb 2023 11:55:59 +0000
Message-ID: <208866.c1426712833@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1426712833
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But somehow I get
> 
> ```
>        last 10 log lines:
>        > Perhaps you used the wrong -p or --strip option?
>        > The text leading up to this was:
>        > --------------------------
>        > |--- src/langs/vala/vala.js
>        > |+++ src/langs/vala/vala.js
>        > --------------------------
>        > File to patch:
>        > Skip this patch? [y]
>        > Skipping patch.
>        > 1 out of 1 hunk ignored
>        For full logs, run 'nix log /nix/store/jxk6ncv5r5i08a8n3r9199d8qdr34na9-workbench-43.3.drv'.
> ```

When I ran the build, I got a hash mismatch for the patch (you probably forgot to update the hash). Updating the hash caused the program to build. Updated hash: `sha256-oV7cAUjzkQjIdrMRzJAn1sO6z4fYLXYOdcFSkUoGCO8=`
