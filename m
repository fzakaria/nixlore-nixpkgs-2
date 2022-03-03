From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Thu, 03 Mar 2022 14:51:40 +0000
Message-ID: <160782.c1058119855@nixpkgs.nixlore.dev>
In-Reply-To: <160782@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#issuecomment-1058119855
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that c169a9c40d4942593e045f19bf23440b621aa420 changed categories in `makeDesktopItem`. I should have rebased to master :sweat_smile:.

I have also fixed `libyuv` in `aarch64` by adding an optional cmakeFlag. 

@IvarWithoutBones `nixpkgs-review` should work now. Hopefully this also fixes @lelongg's build.
