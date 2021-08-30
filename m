From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Mon, 30 Aug 2021 14:44:13 +0000
Message-ID: <130380.c908403067@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-908403067
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please help test if `pantheon.appcenter` can work if you are interested in this package. You can do this by adding [`appcenter`](https://flatpak.elementary.io/repo.flatpakrepo) and/or [`flathub`](https://flathub.org/repo/flathub.flatpakrepo) as a remote following the [NixOS manual](https://nixos.org/manual/nixos/unstable/#module-services-flatpak) then build and run `pantheon.appcenter`, search for some flatpak apps, install or uninstall them. Note that AppStream cache will be missing on its first run, see https://github.com/elementary/os/issues/527. And payments have been disabled since initial packaging as the app will crash when you try to pay (and I have no idea with this currently and I can reproduce this on elementary OS).

(I currently (again) has nothing to do for this PR unless the 6.0.1 blog post mentions something I missed, or change request by reviewers, or the 6.0.2 cycle starts)
