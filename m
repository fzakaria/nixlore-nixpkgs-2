From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc: Make xss optional
Date: Mon, 05 Dec 2022 13:19:49 +0000
Message-ID: <203272.c1337325864@nixpkgs.nixlore.dev>
In-Reply-To: <203272@nixpkgs.nixlore.dev>
References: <203272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203272#issuecomment-1337325864
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the idle detection probably still works when the user runs boinc manually without the NixOS module.
I wonder if we should create a new package like boinc-no-idle-detection and then make that the default for the NixOS module.
