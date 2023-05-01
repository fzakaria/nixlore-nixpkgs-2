From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME updates 2023-04-24 (staging)
Date: Mon, 01 May 2023 07:31:38 +0000
Message-ID: <227907.c1529439976@nixpkgs.nixlore.dev>
In-Reply-To: <227907@nixpkgs.nixlore.dev>
References: <227907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227907#issuecomment-1529439976
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`geary` build regressed now: https://hydra.nixos.org/build/217892787 (same on both `*-linux`)  I haven't tried finding what triggered it, but I'd suspect the vala update.  (Not so easy to verify, as it needs a webkitgtk rebuild.)

Edit: 82cea11923906492263ea968ccd986a01238b5d9
