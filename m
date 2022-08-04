From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkinter/matplotlib: mark tkinter broken if missing, omit from matplotlib
Date: Thu, 04 Aug 2022 10:18:42 +0000
Message-ID: <170565.c1205055188@nixpkgs.nixlore.dev>
In-Reply-To: <170565@nixpkgs.nixlore.dev>
References: <170565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170565#issuecomment-1205055188
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tkinter *is* built from source. `py` is `pythonXYFull`. So, if `pythonXYFull` is built for Power64 and that built comes with tkinter, then this tkinter derivation will copy that part.
