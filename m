From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Mon, 14 Dec 2020 17:28:15 +0000
Message-ID: <106767.c744591896@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-744591896
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis, why did you add option `containers.<name>.pkgs` instead of using the existing option `containers.<name>.config.nixpkgs.pkgs` if your intention seemingly was to set the `pkgs` argument used inside the container modules?
Is your use case still supported with this PR?
