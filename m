From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Tue, 15 Nov 2022 18:05:31 +0000
Message-ID: <200033.c1315684786@nixpkgs.nixlore.dev>
In-Reply-To: <200033@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#issuecomment-1315684786
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, I think github broke a little bit - can't fetch envoy to re-validate hashes
```
$ wget -vvv 'https://github.com/envoyproxy/protoc-gen-validate/archive/v0.6.7.tar.gz'
--2022-11-15 19:04:23--  https://github.com/envoyproxy/protoc-gen-validate/archive/v0.6.7.tar.gz
Resolving github.com... 140.82.121.4
Connecting to github.com|140.82.121.4|:443... connected.
HTTP request sent, awaiting response... 302 Found
Location: https://codeload.github.com/envoyproxy/protoc-gen-validate/tar.gz/v0.6.7 [following]
--2022-11-15 19:04:24--  https://codeload.github.com/envoyproxy/protoc-gen-validate/tar.gz/v0.6.7
Resolving codeload.github.com... 140.82.121.10
Connecting to codeload.github.com|140.82.121.10|:443... connected.
HTTP request sent, awaiting response... 404 Not Found
2022-11-15 19:04:24 ERROR 404: Not Found.
```
