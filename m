From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: enable libsmbclient
Date: Mon, 02 Aug 2021 18:47:31 +0000
Message-ID: <132397.c891250859@nixpkgs.nixlore.dev>
In-Reply-To: <132397@nixpkgs.nixlore.dev>
References: <132397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132397#issuecomment-891250859
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably depending on samba coincidentally through another dependency - if we're going to make this package support it explicitly, we should add it as an input explicitly.
