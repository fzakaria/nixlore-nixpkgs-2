From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Mon, 12 Sep 2022 10:19:54 +0000
Message-ID: <189091.c1243524760@nixpkgs.nixlore.dev>
In-Reply-To: <189091@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#issuecomment-1243524760
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm now using pano with the following overlay:
> 
> I added `pano` to `environment.systemPackages`, but the icon of Danger Zone in settings is missing. Any ideas to fix it?

Good catch!

It looks to be a part of Yaru theme:
```
/nix/store/j3xmq2cajfcwm5885rxi105la33cf78y-yaru-22.04.4/share/icons/Yaru/scalable/emblems/app-remove-symbolic.svg
```
That seems like an unwanted dependency that should be reported upstream.
