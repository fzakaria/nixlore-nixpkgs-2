From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: fix error when share/glib-2.0/schemas is a link
Date: Wed, 16 Mar 2022 15:22:52 +0000
Message-ID: <164420.c1069249632@nixpkgs.nixlore.dev>
In-Reply-To: <164420@nixpkgs.nixlore.dev>
References: <164420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164420#issuecomment-1069249632
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs to be applied to to bublewrap fhs too
use a commit message with `buildFHSUserEnv{Chroot,Bubblewrap}:`

>  what do I need to test to know I didn't break anything?

i'll run a nixpkgs-review once this fix has been applied to both fhsuserenvs
