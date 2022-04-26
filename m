From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.6.1 -> 2.7.0
Date: Tue, 26 Apr 2022 16:39:16 +0000
Message-ID: <170274.c1110013737@nixpkgs.nixlore.dev>
In-Reply-To: <170274@nixpkgs.nixlore.dev>
References: <170274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170274#issuecomment-1110013737
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this should be backported or not; as far as I understand, the issue only manifests with gnome-remote-desktop, because it used an API that wasn't supposed to be public yet AFAIU. However, the version of gnome-remote-desktop which we have on 21.11 only supports VNC, so it's naturally not affected by this issue.
