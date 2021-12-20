From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Mon, 20 Dec 2021 08:34:50 +0000
Message-ID: <145824.c997708183@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-997708183
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to mention a workaround: the `android-file-transfer` program always works way more reliably than libmtp. Including in that scenario. Would be so much better if this library could be integrable inside Dolphin.

Also, am I supposed to install gvfs to get MTP working in KDE/Dolphin? It was not installed in my system before and I was able to connect through MTP as far as I could remember.

Also, I get a similar problem as I reported [here](https://discourse.nixos.org/t/android-file-transfert-mtp-support-has-always-been-half-broken-in-kde/16694), but the errors are not identical (gvfs was not installed, but I also get the same error with gvfs installed). Therefore, I'm not sure if the issue is the same or not.
