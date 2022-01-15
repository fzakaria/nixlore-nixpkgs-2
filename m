From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Enable IPoIB Connected Mode
Date: Sat, 15 Jan 2022 04:39:27 +0000
Message-ID: <130615.c1013609992@nixpkgs.nixlore.dev>
In-Reply-To: <130615@nixpkgs.nixlore.dev>
References: <130615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130615#issuecomment-1013609992
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentle poke. It's important to know that in most cases this does _not_ change the default behavior - The default is still the old Datagram Mode, but it's now _possible_ to switch to Connected Mode (the exceptions are the IB-only Connect-IB cards which default to Connected Mode).
