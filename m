From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Mon, 20 Dec 2021 11:07:16 +0000
Message-ID: <150548.c997823772@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-997823772
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely so, and it can probably be fixed with some configuration changes. Wireplumber overall seems to be unnecessarily eager to connect inputs to the front panel mic input that doesn't even have a mic plugged in. Anyway, seems pretty much to be expected at this stage and in a simpler setup it wouldn't be a problem anyway.
