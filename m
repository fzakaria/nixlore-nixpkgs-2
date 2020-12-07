From: "plcplc" <plcplc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitleeditor: add more gst-plugins
Date: Mon, 07 Dec 2020 09:51:14 +0000
Message-ID: <106076.c739805711@nixpkgs.nixlore.dev>
In-Reply-To: <106076@nixpkgs.nixlore.dev>
References: <106076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106076#issuecomment-739805711
X-GitHub-Login: plcplc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if the ugly plugins in nixpkgs are guarded allowUnfree then subtitleeditor should only depend on the ugly plugins if the allowUnfree= true.

That is probably the best we can do.
