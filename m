From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 5.44.0 -> 6.6.1
Date: Tue, 11 Oct 2022 03:32:51 +0000
Message-ID: <194912.c1274041417@nixpkgs.nixlore.dev>
In-Reply-To: <194912@nixpkgs.nixlore.dev>
References: <194912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194912#issuecomment-1274041417
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having an issue after this upgrade regarding the `ebook-viewer` binary:

```
ebook-viewer                                                         3864ms  Mon 10 Oct 2022 10:28:58 PM CDT
Failed to import PyQt module: PyQt6.QtWebEngineCore with error: No module named 'PyQt6.QtWebEngineCore'
```

Unsure about possible cause; reverting this commit fixes the issue on my machine.
