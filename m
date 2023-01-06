From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Fri, 06 Jan 2023 19:36:51 +0000
Message-ID: <207534.c1374043833@nixpkgs.nixlore.dev>
In-Reply-To: <207534@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#issuecomment-1374043833
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1063721210 about the `nativeBuildInputs` and `buildInputs` stuff aside, the commit order is still wrong. The `mir` commit depends on `eglexternalplatform` before the `eglexternalplatform` commit moved it out of `egl-wayland`.

Those are the only nitpick I can think of, LGTM otherwise. I got `wlcs` packaged on master and Mir's tests working in a branch (which address the Xwayland point from earlier out of necessity), can PR that once this lands.
