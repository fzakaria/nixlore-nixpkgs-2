From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: safeeyes: `swayidle` not detected
Date: Mon, 10 Jul 2023 15:33:58 +0000
Message-ID: <242664.c1629206205@nixpkgs.nixlore.dev>
In-Reply-To: <242664@nixpkgs.nixlore.dev>
References: <242664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242664#issuecomment-1629206205
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely caused by `swayidle` not being referenced in the derivation and SafeEyes runs in its own isolated profile. I don't know how to fix this though (other than putting `swayidle` in the derivation inputs but that would pull `swayidle` everywhere unnecessarily).
