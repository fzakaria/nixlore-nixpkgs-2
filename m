From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Sun, 06 Aug 2023 11:55:40 +0000
Message-ID: <246897.c1666833214@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-1666833214
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reminds me of  https://github.com/NixOS/nixpkgs/pull/226692 with a slightly different scope. 

However I'm not sure I love the idea of mirrored boot. It seems like there is a  potential for side effects by calling `bootctl install` multiple times as it would manipulate efivars each time. 

Also see this comment about the dangers of doing so: https://github.com/NixOS/nixpkgs/issues/152155#issuecomment-1124683974
