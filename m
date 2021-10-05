From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.57.1 -> 0.59.2, gst-plugins-base 1.18.4 -> 1.18.5
Date: Tue, 05 Oct 2021 23:15:25 +0000
Message-ID: <140545.c935033513@nixpkgs.nixlore.dev>
In-Reply-To: <140545@nixpkgs.nixlore.dev>
References: <140545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140545#issuecomment-935033513
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the failing tests for a few python3 packages, gnome-shell builds and launches OK. The libnice fix is also in place.

I went ahead and updated the remaining gstreamer (gst_all_1.*) packages to 1.18.5 and they all built fine. It seemed like a good idea to update those packages together.

I am now going to go back and try to rerun tests for the packages that had test failures & then check if they are failing in regular staging.
