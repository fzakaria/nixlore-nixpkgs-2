From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Thu, 07 Oct 2021 22:53:14 +0000
Message-ID: <139144.c938210202@nixpkgs.nixlore.dev>
In-Reply-To: <139144@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#issuecomment-938210202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All GNOME apps seem to work, the portal too, failing Hydra packages are pretty low (only few leaf Vala packages) so the only remaining thing is extensions but those can be updated separately when they are released.

Unfortunately, it turns out the tests no longer pass. Likely because the shell api we used is now private: https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1970
