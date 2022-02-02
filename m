From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 02 Feb 2022 21:42:49 +0000
Message-ID: <122420.c1028385456@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1028385456
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

entry->d_seekoff = telldir(fs->dir.stream);

I bet it’s this line. I think you need to call the special Synth_telldir function instead.

there is a special one IIRC.
