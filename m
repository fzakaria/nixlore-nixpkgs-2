From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 30 May 2021 00:41:23 +0000
Message-ID: <121583.c850920168@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-850920168
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.  Thanks to the Open VSX Registry API, it is possible to download the metadata of all the extensions available on Open VSX Registry within a few seconds.
    https://open-vsx.org/swagger-ui/
    There are currently 1131 packages inside the registry. Should they all be included?
2.  Should `allowSubstitute = false` be specified for extensions that doesn't require special build process? The main bottleneck when building most of the extensions are downloading, either from the registry or from the binary cache.
3.  Is there a VSCode Marketplace equivalence? I have heard of `extensionGallery.serviceUrl` and `extensionGallery.itemUrl`, but haven't found related documentation.
    https://github.com/eclipse/openvsx/wiki/Using-Open-VSX-in-VS-Code
