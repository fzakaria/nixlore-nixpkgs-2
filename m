From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: update mime types
Date: Fri, 09 Sep 2022 12:24:54 +0000
Message-ID: <188537.c1241913734@nixpkgs.nixlore.dev>
In-Reply-To: <188537@nixpkgs.nixlore.dev>
References: <188537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188537#issuecomment-1241913734
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is such an variant - https://salsa.debian.org/debian/media-types
No mime types available:
```
application/javascript
application/rss+xml
application/x-web-app-manifest+json
text/vnd.rim.location.xloc
```
Also extensions for type `text/xml` are not specified:
```
cat mime.types | grep 'text/xml'
text/xml
text/xml-dtd
text/xml-external-parsed-entity
```

In package `mailcap`:
```
cat mime.types | grep '^text/xml'
text/xml                                        xml xsd rng
text/xml-external-parsed-entity                 ent
```
