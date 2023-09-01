From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM not loading /etc/sddm.conf
Date: Fri, 01 Sep 2023 16:46:59 +0000
Message-ID: <252577.c1703034353@nixpkgs.nixlore.dev>
In-Reply-To: <252577@nixpkgs.nixlore.dev>
References: <252577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252577#issuecomment-1703034353
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

23.05 has SDDM 0.19, which does not support running the greeter on Wayland at all. Even unstable, which has 0.20, still requires special setup. The theme warning appears to be unrelated.
