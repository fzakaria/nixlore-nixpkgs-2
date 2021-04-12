From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: prevent SSE2 instructions in i686 output
Date: Mon, 12 Apr 2021 12:46:34 +0000
Message-ID: <118917.c817781113@nixpkgs.nixlore.dev>
In-Reply-To: <118917@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917#issuecomment-817781113
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think there are many such devices around, just not as desktop/server devices, but rather as routers or other embedded applications.
This PR isn't really targeted towards running NixOS on 'retro' x86 hardware, but rather using single packages from the i686 binary cache on it.

But actually, a minimal NixOS image runs very well (besides polkit crashing because it uses libmozjs which contains rust code).
Sure, for evaluation you might need swap and some patience, but you can deploy it remotely to circumvent that. To be honest the system feels a lot snappier than a Raspberry Pi 3.

![screenshot](https://user-images.githubusercontent.com/3250809/114396425-daebf680-9b9d-11eb-9d17-6bab2527682c.png)
