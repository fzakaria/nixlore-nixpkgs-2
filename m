From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr_3: init at 3.0.5
Date: Wed, 14 Jul 2021 03:57:08 +0000
Message-ID: <130150.c879565856@nixpkgs.nixlore.dev>
In-Reply-To: <130150@nixpkgs.nixlore.dev>
References: <130150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130150#issuecomment-879565856
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know how backwards compatible it is? If it breaks something, we will need to keep the old one as `openexr2` attribute. If it is compatible, we should remove `ilmbase` package.

Also this should target staging since it is a mass rebuild.
