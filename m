From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Wed, 05 Apr 2023 10:08:26 +0000
Message-ID: <212799.c1497240255@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1497240255
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update regarding the above error:

- the `capsfilter` element is missing
- it is contained in gstreamer-core
- it will not be available in `/run/current-system/sw/lib/gstreamer-1.0` when adding `pkgs.gstreamer` to `systemPackages`
- you have to add `pkgs.gstreamer.out` to `systemPackages`
