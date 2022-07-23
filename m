From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 14:21:54 +0000
Message-ID: <182551.c1193133389@nixpkgs.nixlore.dev>
In-Reply-To: <182551@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#issuecomment-1193133389
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the crash on Darwin by building upstream against the release of ncnn in nixpkgs instead of its vendored version. Updating ncnn in nixpkgs to 20220721 eliminates the crash on Darwin.
