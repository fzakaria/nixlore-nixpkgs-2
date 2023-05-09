From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Zero_Hydra_Failures?=
Date: Tue, 09 May 2023 15:07:14 +0000
Message-ID: <230712.c1540333436@nixpkgs.nixlore.dev>
In-Reply-To: <230712@nixpkgs.nixlore.dev>
References: <230712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230712#issuecomment-1540333436
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to filter the failed builds in a way, that builds failing only because of a dependency, are not considered failed? 
Because that would give a better overview, over how many packages actually need fixing.
For example, i just had a look at `plasma5Packages.pix` which only fails because of `libsForQt5.mauikit-imagetools`.
(i don't understand why it fails tho, something with `struct Pix` not being defined but used ¯\\\_(ツ)\_/¯)
