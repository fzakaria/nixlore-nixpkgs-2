From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: 3.1.5 -> 3.2.0
Date: Mon, 13 Dec 2021 04:37:12 +0000
Message-ID: <141834.c992104709@nixpkgs.nixlore.dev>
In-Reply-To: <141834@nixpkgs.nixlore.dev>
References: <141834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141834#issuecomment-992104709
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for information, notejot 3.3.3 (tagged 3.4.9) or later requires libadwaita 1.0.0.beta1 because it reflects the changes introduced in https://gitlab.gnome.org/GNOME/libadwaita/-/merge_requests/38. libadwaita 1.0.0.beta1 requires GTK 4.5 (which is a development version) and meson 0.59 (there is WIP  PR in nixpkgs bumping this to 0.60 and this is not trivial work). So I am not going to bump notejot before all the dependency requirements are met (i.e. before GNOME 42 is out).


Update: Just saw the pending libadwaita and GTK update, opened #153022 just to make sure I won't forget this.
