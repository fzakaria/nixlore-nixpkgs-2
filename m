From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nginx config
Date: Sat, 15 Aug 2020 19:24:45 +0000
Message-ID: <95508.c674438257@nixpkgs.nixlore.dev>
In-Reply-To: <95508@nixpkgs.nixlore.dev>
References: <95508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95508#issuecomment-674438257
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does look alot better already!

One error in the Nextcloud logs is still there:

```
Aug 15 21:21:58 files Nextcloud[850]: {"reqId":"U3w4qFpXZ6KPGrtfx9uO","level":3,"time":"2020-08-15T19:21:58+00:00","remoteAddr":"2003:e5:3f37:103:c88e:901b:54a5:5463","user":"hexa","app":"lib","method":"GET","url":"/apps/maps/","message":"ResourceLocator can not find a web root (root: /var/lib/nextcloud/store-apps/maps, file: css/maps/4d3b-14bb-style.css?v=966826b4e0c8f3f79aed96cd8fa5a4a3, webRoot: , throw: true)","userAgent":"Mozilla/5.0 (X11; Linux x86_64; rv:79.0) Gecko/20100101 Firefox/79.0","version":"19.0.1.1"}
```

That files is located at `/var/lib/nextcloud/data/appdata_ocrt1n1yccv6/css/maps/4d3b-14bb-style.css`.

That being said, I don't see the related error in the Firefox networking tab.
