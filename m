From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 13:05:32 +0000
Message-ID: <216245.c3744239265@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3744239265
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, trying out the PR for a while and works perfect on my thinkpad x13 4th gen. Small issue: opencv takes ages to build as it uses the gtk3 override which is not cached by hydra. I tried swaping it for `python3Packages.opencv4Full` which is cached and includes gtk3 and it worked flawlessly.

Good to know. Will use `opencv4Full` then.
