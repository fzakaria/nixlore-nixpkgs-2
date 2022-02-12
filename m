From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sat, 12 Feb 2022 15:37:37 +0000
Message-ID: <121583.c1037260624@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-1037260624
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally plan to extract extension identifiers from the `index.json` fetched from the obsolete `cacheUrl` (https://vscode.blob.core.windows.net/gallery/index) so that we can have 2000+ new extensions from the Marketplace.
Now I think we had better drop the file (`index`) and prevent any of the derived work from entering the source tree considering the EULA of the VSCode Marketplace.

BTW, I'm working on some fixes related to my research work, and is running out of time recently. It would take a while before I could port the custom build process here from `vscode-extension`. (The extensions that only go through the standard build process should now be usable.)
