From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: 3.7.2218.45-1 -> 3.8.2259.37-1
Date: Wed, 05 May 2021 14:11:26 +0000
Message-ID: <121598.c832720551@nixpkgs.nixlore.dev>
In-Reply-To: <121598@nixpkgs.nixlore.dev>
References: <121598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121598#issuecomment-832720551
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no! Have you tried overriding the drv?  I call vivaldi as `vivaldi.override{proprietaryCodecs=true; enableWidevine=true;}` in my nixos config and verified by following https://help.vivaldi.com/desktop/media/widevinecdm-eme-drm-netflix-amazon-spotify/ .

What version of vivaldi are you upgrading from?
