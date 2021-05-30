From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: don't use --reuse-key
Date: Sun, 30 May 2021 19:12:30 +0000
Message-ID: <124950.c851047056@nixpkgs.nixlore.dev>
In-Reply-To: <124950@nixpkgs.nixlore.dev>
References: <124950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124950#issuecomment-851047056
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My vote is to not introduce a new option, and to instead let users utilise the extra*Flags options. Previously when we've added options for features for a particular provider it has made migration away from it harder (e.g. when we moved from simp-le to lego).
