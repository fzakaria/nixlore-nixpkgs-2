From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for `openai-hs`
Date: Fri, 07 Apr 2023 21:36:38 +0000
Message-ID: <223590.c1500665876@nixpkgs.nixlore.dev>
In-Reply-To: <223590@nixpkgs.nixlore.dev>
References: <223590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223590#issuecomment-1500665876
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openai-hs currently still has a build error on x86 linux: https://hydra.nixos.org/log/x80hzbi4b3zfwz636mvs222h00gi4vzh-openai-hs-0.2.2.0.drv

I will refrain from marking it broken again for this merge because it apparently works at least on darwin.
But unless we do some kind of intervention it will get marked broken semi-automatically in the future.
