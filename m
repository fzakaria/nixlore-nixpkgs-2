From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gum: init at 0.1.0
Date: Sat, 30 Jul 2022 02:48:26 +0000
Message-ID: <183396.c1200072699@nixpkgs.nixlore.dev>
In-Reply-To: <183396@nixpkgs.nixlore.dev>
References: <183396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183396#issuecomment-1200072699
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.17.10 for `x86_64-linux` on d9536b9b1e33377fb520e115bc8588d093ed97be (your `nixpkgs` input) corresponds to `/nix/store/cy0yxszv2ny0dsybz6j786x9rmajai9v-go-1.17.10`, but it looks like you're building `/nix/store/p3hzj4gp3pbd8cm1hpbk148s8sh21858-go-1.17.10`. Clearly there's *something* weird happening here, but I'm really not sure what.

If you can create a minimal example that I can use to reproduce the issue, I'd be happy to take a look. But right now I'm not sure at all what could be going on here.
