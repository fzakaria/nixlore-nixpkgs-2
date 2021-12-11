From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sat, 11 Dec 2021 19:25:43 +0000
Message-ID: <121583.c991757645@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-991757645
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the code implementing the serviceUrl and itemUrl adapter in the Open VSX project:

https://github.com/eclipse/openvsx/tree/f653161c7bd9b08ae80ba24df758839d72bc0fe0/server/src/main/java/org/eclipse/openvsx/adapter

The corresponding urls are:
```json
"extensionsGallery": { "serviceUrl": "https://open-vsx.org/vscode/gallery", "itemUrl": "https://open-vsx.org/vscode/item" }
```

They may help us figure out a way to query the extension list of VSCode Marketplace.
