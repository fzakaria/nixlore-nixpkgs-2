From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amdgpu-pro-libs: init at 5.4.5
Date: Sun, 22 Oct 2023 11:45:28 +0000
Message-ID: <229886.c1774071706@nixpkgs.nixlore.dev>
In-Reply-To: <229886@nixpkgs.nixlore.dev>
References: <229886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229886#issuecomment-1774071706
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @PedroHLC said current `amdgpu-pro` seems to provide most of those libs from this PR but is a bit outdated. 
So looking at it, current amdgpu-pro should be updated  instead adding new libs but I'm not really willing to maintain/update dkms module with all related driver settings.

I have libs from this PR in my nur [repo](https://github.com/materusPL/Nixerus/tree/master/pkgs/libs/amdgpu-pro-libs)
