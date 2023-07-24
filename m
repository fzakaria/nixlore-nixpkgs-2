From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: 0.6.21 -> 0.6.23
Date: Mon, 24 Jul 2023 13:13:03 +0000
Message-ID: <244454.c1647887082@nixpkgs.nixlore.dev>
In-Reply-To: <244454@nixpkgs.nixlore.dev>
References: <244454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244454#issuecomment-1647887082
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @emilazy :) I applied your patch and indeed the package now builds, though for some reason the nixos tests fail on x86_64-darwin: [logs here](https://logs.ofborg.org/?attempt_id=01b47dbd-cf01-4199-89bc-9e3d69abaf08&key=nixos%2Fnixpkgs.244454).

Any experience with this sort of error? Thank you!

EDIT: Okay, figured it out. Thanks anyway!
