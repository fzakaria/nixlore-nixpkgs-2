From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-backgrounds: stable image paths
Date: Wed, 18 Aug 2021 05:50:24 +0000
Message-ID: <134509.c900830306@nixpkgs.nixlore.dev>
In-Reply-To: <134509@nixpkgs.nixlore.dev>
References: <134509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134509#issuecomment-900830306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I do not think we need to worry about anything but NixOS here. But I think it still makes sense to include the comment in the module so I do not accidentally remove it in the future. And the explicit `pathsToLink` for the same reason.
