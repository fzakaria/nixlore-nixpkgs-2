From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phosh: 0.11.0 -> 0.12.0, phoc: 0.7.0 -> 0.7.1
Date: Sun, 04 Jul 2021 12:34:22 +0000
Message-ID: <128852.c873580885@nixpkgs.nixlore.dev>
In-Reply-To: <128852@nixpkgs.nixlore.dev>
References: <128852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128852#issuecomment-873580885
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog for phosh 0.12.0 mentions that the following patches in other packages are needed:
* "glib: gdbusobjectmanagerclient: Call GetManagedObjects async. Otherwise gnome-calls and phosh will block on each other on startup blocking the whole UI."
* "wlroots (>= 0.12.0):  Layer shell restrictions. See #422. Otherwise phosh will fail to start."

Might be worth skipping 0.12.0?
