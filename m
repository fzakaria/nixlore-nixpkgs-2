From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Thu, 22 Sep 2022 20:08:59 +0000
Message-ID: <192370.c1255496427@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1255496427
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM From my testing, this issue does not occur under GNOME but does under sway and i3. I tested both `glib` and `gtk3` as buildInputs and both worked so I chose to add `glib` because I assumed it would make the closure smaller (although I'm not so sure).
