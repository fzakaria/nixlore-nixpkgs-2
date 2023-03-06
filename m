From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for vscode-extensions.ms-vscode-remote.remote-containers
Date: Mon, 06 Mar 2023 18:26:21 +0000
Message-ID: <182397.c1456719778@nixpkgs.nixlore.dev>
In-Reply-To: <182397@nixpkgs.nixlore.dev>
References: <182397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182397#issuecomment-1456719778
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, it seems to be working fine now without any modifications.
> 
> I'll close this as it can be added with `pkgs.vscode-utils.extensionsFromVscodeMarketplace`.

It might be worth to have this extension explicitly in NixPkgs, as it can be difficult for users to figure out,
- what version of the plugin they need for the VSCode version in NixPkgs
- what the hash corresponding to that plugin version shall be

~Should we thus re-open this issue? Or create a new one?~

(Edit: Re-opened inadvertently when posting this comment due to hitting the wrong button. I'll leave it open for now, though.)
