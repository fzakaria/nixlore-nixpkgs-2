From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Fri, 18 Nov 2022 02:11:54 +0000
Message-ID: <201367.c1319457216@nixpkgs.nixlore.dev>
In-Reply-To: <201367@nixpkgs.nixlore.dev>
References: <201367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201367#issuecomment-1319457216
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not using pipewire on my system, so I assume the new `pipewireSupport ? stdenv.isLinux` is causing this.

About this specifically, have you tried to force another output? I will upload a patch to render this option false by default.
