From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.5.0 -> 1.5.1
Date: Thu, 11 Feb 2021 23:14:17 +0000
Message-ID: <111605.c777857842@nixpkgs.nixlore.dev>
In-Reply-To: <111605@nixpkgs.nixlore.dev>
References: <111605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111605#issuecomment-777857842
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me just the wlroots build is broken for some reason. `fuzzel` neither depends on `wayland-server` nor specifies a version constraint for any dependency.
