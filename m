From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-usage: 3.33.2 -> 3.32.0
Date: Sat, 15 Aug 2020 02:27:41 +0000
Message-ID: <95396.c674335652@nixpkgs.nixlore.dev>
In-Reply-To: <95396@nixpkgs.nixlore.dev>
References: <95396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95396#issuecomment-674335652
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is the versionPolicy global is for stable versions but we need to make an exception for this package's `updateScript = { ... versionPolicy = ...`
