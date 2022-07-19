From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: add runtime dependency of clipboard commands
Date: Tue, 19 Jul 2022 07:54:30 +0000
Message-ID: <182011.r1042983173@nixpkgs.nixlore.dev>
In-Reply-To: <182011@nixpkgs.nixlore.dev>
References: <182011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182011#pullrequestreview-1042983173
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using xclip as the default command assumes that `stdenv.isLinux = true` implies the environment is also using X11.  With is not necessarily true, it might be Wayland.  I don't know if `xclip` works in that case at all, does somebody know it?
