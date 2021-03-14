From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: adding ability to disable X11 support
Date: Sun, 14 Mar 2021 22:45:58 +0000
Message-ID: <116301.c798994177@nixpkgs.nixlore.dev>
In-Reply-To: <116301@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301#issuecomment-798994177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is a necessary feature? Seems like setting some inputs to `null` like for `imagemagick_light` in `all-packages.nix` is totally sufficient.
