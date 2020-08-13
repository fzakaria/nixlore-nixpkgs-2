From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud: Missing routes
Date: Thu, 13 Aug 2020 16:55:57 +0000
Message-ID: <95293.c673591486@nixpkgs.nixlore.dev>
In-Reply-To: <95293@nixpkgs.nixlore.dev>
References: <95293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95293#issuecomment-673591486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also installed the maps application and it seems there are more routes missing.

```
Aug 13 18:48:05 files Nextcloud[4330]: {"reqId":"8Re3vcyJtydRhGQM1YTU","level":3,"time":"2020-08-13T16:48:05+00:00","remoteAddr":"2003:df:6f18:2500:4fd9:5b6c:89be:b87c","user":"fe2e66ac-08a0-103a-995b-d909063d475d","app":"lib","method":"GET","url":"/apps/maps/","message":"ResourceLocator can not find a web root (root: /var/lib/nextcloud/store-apps/maps, file: css/maps/4d3b-14bb-style.css?v=966826b4e0c8f3f79aed96cd8fa5a4a3, webRoot: , throw: true)","userAgent":"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/84.0.4147.89 Safari/537.36","version":"19.0.1.1"}
```

The file requested is located at `/var/lib/nextcloud/data/appdata_ocrt1n1yccv6/css/maps/4d3b-14bb-style.css`, but I guess a more generic routes is warranted.
