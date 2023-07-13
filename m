From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Thu, 13 Jul 2023 12:34:31 +0000
Message-ID: <242970.c1634165784@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1634165784
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issue as NickCao.

> uncaught exception: ParserError: invalid line (no token ";" or ":") "America/Toronto[2023c]" calStorageHelpers.jsm:83:36

I can confirm that setting `TZ=UTC` works around this issue. 

The failure mode is quite strange. Large parts of the UI just disappear or are made unavailable. But they come back after setting the TZ environment variable. I thought the new UI was a complete disaster, but now it seems to be quite nice.
