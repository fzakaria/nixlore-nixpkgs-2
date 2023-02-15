From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [22.11] rustc: 1.64.0 -> 1.66.1
Date: Wed, 15 Feb 2023 01:19:19 +0000
Message-ID: <213287.c1430614587@nixpkgs.nixlore.dev>
In-Reply-To: <213287@nixpkgs.nixlore.dev>
References: <213287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213287#issuecomment-1430614587
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following fixes need to be picked as well
- firefox-unwrapped: cdf02835ebf93dae3d38f665ce3530106f59b7db
- spidermonkey: 77a214e764811aa5f4d3d4385439de4b28921171
- rpm-ostree: 97655c9381b780fc1fc5bfc5c9a8288a895bf52d
  - only the `NIX_LDDLAGS` change, not the version bump
- zerotierone: ba3db3e4733416b9d1a3b08ebfd31bdfc693e7c9
