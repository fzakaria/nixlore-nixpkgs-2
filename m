From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Wed, 24 Jun 2020 18:33:54 +0000
Message-ID: <91213.c648993547@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-648993547
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Actually I am a bit surprised the requiredPackages list is that large.

yeah, me too. the worst part is that most of it is actually needed by nixos core tools like nixos-rebuild... **implicitly**
