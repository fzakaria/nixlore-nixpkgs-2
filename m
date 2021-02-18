From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Thu, 18 Feb 2021 13:20:50 +0000
Message-ID: <107784.c781338844@nixpkgs.nixlore.dev>
In-Reply-To: <107784@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#issuecomment-781338844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is worth to think about output splitting for the future:

```
adoptopenjdk-bin: Ask if ouput path include (211.2K) could be split with outputs = [ ... "dev" ];
adoptopenjdk-bin: Ask if ouput path lib (227.7M) could be split with outputs = [ ... "lib" ];
graalvm11-ce: Ask if ouput path include (220.4K) could be split with outputs = [ ... "dev" ];
graalvm11-ce: Ask if ouput path lib (645.8M) could be split with outputs = [ ... "lib" ];
graalvm8-ce: Ask if ouput path include (212.7K) could be split with outputs = [ ... "dev" ];
graalvm8-ce: Ask if ouput path lib (109.5M) could be split with outputs = [ ... "lib" ];
zulu: Ask if ouput path include (211.2K) could be split with outputs = [ ... "dev" ];
zulu: Ask if ouput path lib (227.8M) could be split with outputs = [ ... "lib" ];
zulu8: Ask if ouput path include (203.3K) could be split with outputs = [ ... "dev" ];
zulu8: Ask if ouput path lib (37.5M) could be split with outputs = [ ... "lib" ];
```
