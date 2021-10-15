From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Fri, 15 Oct 2021 14:01:45 +0000
Message-ID: <141242.c944326747@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-944326747
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created https://github.com/NixOS/nixpkgs/pull/141771, which I think contains a good fix for the localstatedir.
I also removed the need to include gnutls in the path of libvirt by referencing certtools directly in the appropriate binary.
