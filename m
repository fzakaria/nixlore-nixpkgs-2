From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages environment doesn't build with integer-simple
Date: Thu, 19 Jan 2023 16:53:33 +0000
Message-ID: <153319.c1397297737@nixpkgs.nixlore.dev>
In-Reply-To: <153319@nixpkgs.nixlore.dev>
References: <153319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153319#issuecomment-1397297737
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@locallycompact It'd be nice if you could try narrowing down the issue further in the future! In this case it's a piece of cake, as it affects all `ghcWithPackages` environments that are not “empty” using a hadrian-built GHC: #211608.
