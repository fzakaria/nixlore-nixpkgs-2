From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Tue, 22 Jun 2021 15:40:25 +0000
Message-ID: <127519.c866097642@nixpkgs.nixlore.dev>
In-Reply-To: <127519@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#issuecomment-866097642
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this may change the hashes of vendorSha256 in existing packages that are using buildGoModule.

this feels like a pretty good reason to not force bump everything immediately - but instead give maintainers a chance to upgrade their modules as upstreams jump to 1.17
