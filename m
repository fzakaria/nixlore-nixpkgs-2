From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtual console font when hidpi is set to true gets reset to small default
Date: Tue, 01 Jun 2021 05:41:00 +0000
Message-ID: <125109.c851829277@nixpkgs.nixlore.dev>
In-Reply-To: <125109@nixpkgs.nixlore.dev>
References: <125109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125109#issuecomment-851829277
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may need suggest amdgpu module in this case:

https://github.com/NixOS/nixos-hardware/blob/b2186d6c3cdc58fb3a8def0f608bcae61138cc6f/common/gpu/amd/default.nix#L4
