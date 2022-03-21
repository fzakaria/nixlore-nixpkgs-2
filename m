From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker fails due to storage driver (ZFS with Zen Kernel)
Date: Mon, 21 Mar 2022 10:10:11 +0000
Message-ID: <158459.c1073713741@nixpkgs.nixlore.dev>
In-Reply-To: <158459@nixpkgs.nixlore.dev>
References: <158459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158459#issuecomment-1073713741
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, for some reason I think my /var/lib/docker was corrupted. After simply rm-ing it, it works fine now. It was my development machine so no data to lose anyway. All my other machines never had this issue.
