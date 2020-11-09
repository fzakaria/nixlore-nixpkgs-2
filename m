From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulseaudio: hsphfpd implementation
Date: Mon, 09 Nov 2020 17:22:51 +0000
Message-ID: <101787.c724155730@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787#issuecomment-724155730
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we can get this in a mergable state by adding a second duplicate pulseaudio derivation for the hsphfpd-patched version.  Then we don't need to modify the default pulseaudio and don't cause any mass rebuilds.  I'm currently running this and it seems to work fine.

@eadwu Is it ok if I take over the PR and make changes along those lines?  We want to get the hsphfpd part merged anyhow since apparently pipewire can use it as well now.
