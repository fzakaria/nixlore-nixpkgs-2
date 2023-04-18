From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Tue, 18 Apr 2023 21:57:59 +0000
Message-ID: <225143.c1513840098@nixpkgs.nixlore.dev>
In-Reply-To: <225143@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#issuecomment-1513840098
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override solution is suitable, thanks.

It's still not quite as useful as split derivations (each change to the plugin list will require building all of them), but that's not too bad.
