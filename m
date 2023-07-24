From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: installer ISO is no longer bootable using ventoy after grub update
Date: Mon, 24 Jul 2023 05:31:09 +0000
Message-ID: <245101.c1647234877@nixpkgs.nixlore.dev>
In-Reply-To: <245101@nixpkgs.nixlore.dev>
References: <245101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245101#issuecomment-1647234877
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it worked for me. How old is your image build? There are some weird regressions with graphical mode GRUB that led it to being disabled by default somewhat recently, and the text mode works fine on every machine I've tried it on.
