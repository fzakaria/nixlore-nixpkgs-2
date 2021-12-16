From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt.sh: get sha256 from server
Date: Thu, 16 Dec 2021 21:41:54 +0000
Message-ID: <148121.c996215718@nixpkgs.nixlore.dev>
In-Reply-To: <148121@nixpkgs.nixlore.dev>
References: <148121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148121#issuecomment-996215718
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested your script with kde-frameworks, comparing the output with #150669 and noticed some `srcs` missing in your output:
```
kdelibs4support
kdesignerplugin
kdewebkit
khtml
kjs
kjsembed
kmediaplayer
kross
kxmlrpcclient
```
These got successfully fetched by the previous script. Do you know why are they missing?
