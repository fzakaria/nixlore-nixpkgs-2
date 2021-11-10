From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Wed, 10 Nov 2021 16:23:29 +0000
Message-ID: <121583.c965509016@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-965509016
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes hours to download all the OpenVSX extensions (~1000 currently). I have filed a [feature request](https://github.com/eclipse/openvsx/issues/311) at eclipse/openvsx to enable SHA256 query, but haven't receive a response yet. The time isn't unreasonably long considering the benefits to bring all the extensions on OpenVSX to Nixpkgs users, and that it is just a bootstrap process.

By the way, there are currently ~200 VSCode Marketplace packages under `vscode-extensions`, which will be moved to `vscode-registries.vscode-marketplace.extensions` and alias back to `vscode-extensions`.
