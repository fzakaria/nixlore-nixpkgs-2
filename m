From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardkernel_4_14: 4.14.165-172 -> 4.14.180-176
Date: Tue, 30 Nov 2021 18:39:02 +0000
Message-ID: <93017.c982911925@nixpkgs.nixlore.dev>
In-Reply-To: <93017@nixpkgs.nixlore.dev>
References: <93017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93017#issuecomment-982911925
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek I doubt it has any influence on it - nothing should use this kernel by default, e.g. the sd-image-armv7l-multiplatform will use the regular kernel. But that seems to be broken by including zfs while zfs is marked broken on armv7 …
