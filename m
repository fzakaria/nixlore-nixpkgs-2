From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Mon, 28 Mar 2022 01:17:59 +0000
Message-ID: <109133.c1080081355@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-1080081355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you had DRM enabled / working, does it still work?

It gets disabled and needs to be manually reenabled.

>  Can you enable / use DRM after this change without having to recompile FF?

Yes. Setting

```
  pref("media.gmp-widevinecdm.visible", true);
  pref("media.gmp-widevinecdm.enabled", true);
```

via `about:config`.
