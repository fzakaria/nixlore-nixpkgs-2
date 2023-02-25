From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add additional hook configuration options
Date: Sat, 25 Feb 2023 15:07:17 +0000
Message-ID: <217908.c1445138642@nixpkgs.nixlore.dev>
In-Reply-To: <217908@nixpkgs.nixlore.dev>
References: <217908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217908#issuecomment-1445138642
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't allow any more configuration than is currently possible, does it? We have a JSON `freeformType`.

You are entirely correct- I hadn't come across it before, missed it in `webhook.nix`,  and tend to rely on `https://search.nixos.org/options?` in discovering options.

Do you see any value in adding this? Do you know if there is any work on making `freeFormType` more discoverable (without inspecting option declarations)?
