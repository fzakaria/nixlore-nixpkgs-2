From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: rename to gnome-secrets, 5.1 -> 6.1
Date: Sun, 20 Mar 2022 10:19:01 +0000
Message-ID: <157314.c1073218010@nixpkgs.nixlore.dev>
In-Reply-To: <157314@nixpkgs.nixlore.dev>
References: <157314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157314#issuecomment-1073218010
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is broke by Python unstable 2022-01-13 https://github.com/Nixos/nixpkgs/commit/986559bac000f79d1897fe9cbd95225ad8a19417, which introduced the change of https://github.com/hynek/argon2-cffi/releases/tag/21.2.0. Maybe argon2_cffi needs to propagate argon2-cffi-bindings.
