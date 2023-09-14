From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for building sd-image with a FS other than Ext4
Date: Thu, 14 Sep 2023 19:05:28 +0000
Message-ID: <252868.c1719991129@nixpkgs.nixlore.dev>
In-Reply-To: <252868@nixpkgs.nixlore.dev>
References: <252868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252868#issuecomment-1719991129
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your response. For now I've settled using ext4, but I still think locking the generator to ext4 isn't ideal.

I understand what you're saying about creating APIs that aren't meant to be trusted, however. Maybe filesystem part of the build could accept a different derivation to use? That would make it easier to generate an image with a different fs, while not making it feel like a "supported" feature.
