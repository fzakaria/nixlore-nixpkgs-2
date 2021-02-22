From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Mon, 22 Feb 2021 21:39:41 +0000
Message-ID: <113976.c783692713@nixpkgs.nixlore.dev>
In-Reply-To: <113976@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#issuecomment-783692713
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lourkeur - I added a longDescription with notes about how to load the extension in both Chromium and Firefox.  Thanks!

@SuperSandro2000 - I applied your suggestions.  Thanks!

 * I'll use --width=999 with nixfmt from now on to save you that trouble in future.
 * I felt bad about `bash foo.sh` being less locally-readable than `sh foo.sh`, so I switched to `patchShebangs` & direct invocation to avoid making assumptions about which shell to use.
