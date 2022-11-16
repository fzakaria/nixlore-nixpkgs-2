From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: build with meson
Date: Wed, 16 Nov 2022 10:38:33 +0000
Message-ID: <201379.c1316778830@nixpkgs.nixlore.dev>
In-Reply-To: <201379@nixpkgs.nixlore.dev>
References: <201379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201379#issuecomment-1316778830
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently MPV includes an osxbundle target or something now, we should probably use that instead of our own install script for Darwin?
