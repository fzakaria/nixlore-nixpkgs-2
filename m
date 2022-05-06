From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Fri, 06 May 2022 12:31:28 +0000
Message-ID: <171666.c1119566842@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#issuecomment-1119566842
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The netboot image is reduced by 11 Mb. Relevant, because grub2 cannot load an initrd larger than 800 Mb.
