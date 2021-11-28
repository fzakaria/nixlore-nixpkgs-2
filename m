From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add wrapGAppsHook fixing open/save GUI
Date: Sun, 28 Nov 2021 00:08:03 +0000
Message-ID: <147592.c980810112@nixpkgs.nixlore.dev>
In-Reply-To: <147592@nixpkgs.nixlore.dev>
References: <147592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147592#issuecomment-980810112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt uses GTK internally on some systems and GTK file chooser requires GSettings schemas installed, which `wrapGAppsHook` fixes by adding them to `XDG_DATA_DIRS` using wrapper.
