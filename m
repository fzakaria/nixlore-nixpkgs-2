From: "luis-caldas" <luis-caldas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: added patch to support master_preferences
Date: Sat, 20 Aug 2022 13:05:05 +0000
Message-ID: <187300.c1221311499@nixpkgs.nixlore.dev>
In-Reply-To: <187300@nixpkgs.nixlore.dev>
References: <187300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187300#issuecomment-1221311499
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats how other distros have been handling the issue: [Debian](https://sources.debian.org/patches/chromium/104.0.5112.101-1/debianization/master-preferences.patch/), [Fedora](https://src.fedoraproject.org/rpms/chromium/blob/rawhide/f/chromium-68.0.3440.106-master-prefs-path.patch).
We have been hardcoding these paths also on the module options.
