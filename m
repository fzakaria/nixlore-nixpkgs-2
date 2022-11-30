From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak text-builder-linear
Date: Wed, 30 Nov 2022 01:38:52 +0000
Message-ID: <203590.c1331536044@nixpkgs.nixlore.dev>
In-Reply-To: <203590@nixpkgs.nixlore.dev>
References: <203590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203590#issuecomment-1331536044
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

text-builder-linear is newer than text 2.0 and doesn't support older versions. I would suggest only fixing it on 9.4 and leaving it broken for older ghcs .
