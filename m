From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 30 May 2021 02:14:02 +0000
Message-ID: <121583.c850928228@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-850928228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are currently 1131 packages inside the registry. Should they all be included?

In nixpkgs? Probably not in file form because I am pretty sure most of them would be unused and the repo would grow by a lot. Maybe it could be done programmatically without listing them all?

> Should allowSubstitute = false be specified for extensions that doesn't require special build process? 

That wouldn't be a bad idea if the downloads are not yanked.

> Is there a VSCode Marketplace equivalence? I have heard of extensionGallery.serviceUrl and extensionGallery.itemUrl, but haven't found related documentation.

Not sure but those are the endpoints I know.

extensionGallery.itemUrl=https://marketplace.visualstudio.com/items
extensionGallery.serviceUrl=https://marketplace.visualstudio.com/_apis/public/gallery
