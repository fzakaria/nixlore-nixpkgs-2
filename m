From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Wed, 31 Mar 2021 23:45:17 +0000
Message-ID: <118185.c811535656@nixpkgs.nixlore.dev>
In-Reply-To: <118185@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#issuecomment-811535656
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the Makefile is hardcoded to try and use rpm, but it fails-safe if rpm isn't available. The only effect is that the build prints an "rpm: command not found" message, which I could patch out, but chose not to to keep the patching minimal.
