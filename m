From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Tue, 18 Apr 2023 22:16:12 +0000
Message-ID: <225143.c1513856747@nixpkgs.nixlore.dev>
In-Reply-To: <225143@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#issuecomment-1513856747
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The override solution is suitable, thanks.

Awesome! Thank you :)

> It's still not quite as useful as split derivations (each change to the plugin list will require building all of them), but that's not too bad.

You can still do `gst-plugins-rswebrtc = gst-plugins-rs.override { plugins = [ "webrtc" ]; }` if you would really like for each individual plugin, since this allows for general composition (I'm just not sure that's useful by default for most users)
