From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-lsp: use buildGoModule
Date: Mon, 06 Jun 2022 22:27:40 +0000
Message-ID: <176616.c1147996848@nixpkgs.nixlore.dev>
In-Reply-To: <176616@nixpkgs.nixlore.dev>
References: <176616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176616#issuecomment-1147996848
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still believe `vendorSha256` should be specified so we can fetch the deps ourself snd stop relying on upstream. This is what's recommended and I believe there are more reasons to do it that way. `deleteVendor` doesn't seem to be needed though.
