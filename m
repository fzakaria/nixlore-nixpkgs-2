From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yaru: no shell theme (for GNOME Shell)
Date: Sun, 28 Jun 2020 10:17:58 +0000
Message-ID: <91710.c650729782@nixpkgs.nixlore.dev>
In-Reply-To: <91710@nixpkgs.nixlore.dev>
References: <91710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91710#issuecomment-650729782
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't personally use GNOME, but I guess you could try passing the `gnome-shell` option (`-Dgnome-shell` I think) to the meson flags somehow: [source](https://github.com/ubuntu/yaru/blob/95718a3508235c1f855a614e424958a62f7bf6d4/meson.build#L8-L17)
