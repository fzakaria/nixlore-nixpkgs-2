From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 17:44:29 +0000
Message-ID: <164317.r912029730@nixpkgs.nixlore.dev>
In-Reply-To: <164317@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#pullrequestreview-912029730
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some ideas.

Systemd module code could be made less odd by making better use of the module system; techniques such as `imports` in submodules, and internal options that perform "computation" like generating unit files and scripts.
