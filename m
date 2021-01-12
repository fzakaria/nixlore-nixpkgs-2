From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TabFS: Mount your Browser Tabs as a Filesystem
Date: Tue, 12 Jan 2021 13:43:23 +0000
Message-ID: <108154.c758662888@nixpkgs.nixlore.dev>
In-Reply-To: <108154@nixpkgs.nixlore.dev>
References: <108154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108154#issuecomment-758662888
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tu-maurice  It still fails to load:

> Unchecked runtime.lastError: Specified native messaging host not found.
>
> _generated_background_page.html:0 (anonymous function)

I've found an extension extension package named `chrome-token-signing` which is defined in the following path in Nixpkgs: `pkgs/tools/security/chrome-token-signing/default.nix`.

If you don't debug the extension on Chromium, someone may work on it later.
