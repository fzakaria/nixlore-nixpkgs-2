From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Fri, 01 Apr 2022 17:02:34 +0000
Message-ID: <121583.c1086141047@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-1086141047
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered something called **extension packs**, which aren't managed properly by the current `vscode-extensions` framework.

It's quite easy to get the information -- by fetching the attribute `extensionPack` from `package.json` when bootstrapping / updating `registry-reference-list.json`, but we need to find a way to inject those dependent extensions and their dependent extensions ... into the VSCode / Codium.
