From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: G'Mic missing from Krita
Date: Mon, 29 Jan 2024 04:54:07 +0000
Message-ID: <163645.c1913959444@nixpkgs.nixlore.dev>
In-Reply-To: <163645@nixpkgs.nixlore.dev>
References: <163645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163645#issuecomment-1913959444
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So close! I got the "Q'MIC-qt for Krita" window to open by manipulating `KRITA_PLUGIN_PATH`:

![image](https://github.com/NixOS/nixpkgs/assets/31388299/022736d1-9389-4cd8-b3b3-26e2e3bf069d)

Unfortunately it segfaults the moment I try to use any of the filters:
```
*** stack smashing detected ***: terminated
Magick: abort due to signal 6 (SIGABRT) "Abort"...
```

Progress at https://github.com/lelgenio/nixpkgs/commit/48723975f551fce5aa459ece801c8920b9667bfc
