From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 16 Dec 2022 10:20:57 +0000
Message-ID: <188002.c1354514092@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1354514092
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, these changes are not required?
```diff
-    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];
+    modules = [ nginxModules.brotli nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];
```
This module included to default:
```
        example = literalExpression "[ pkgs.nginxModules.moreheaders ]";
```
