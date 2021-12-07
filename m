From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Restart systemd when system.conf is changed
Date: Tue, 07 Dec 2021 12:11:50 +0000
Message-ID: <149342.c987868489@nixpkgs.nixlore.dev>
In-Reply-To: <149342@nixpkgs.nixlore.dev>
References: <149342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149342#issuecomment-987868489
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this not compare the contents instead of the paths? Or is the config stored under its output hash?
