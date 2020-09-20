From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking GNOME 3.38 update in September
Date: Sun, 20 Sep 2020 19:45:08 +0000
Message-ID: <95248.c695827779@nixpkgs.nixlore.dev>
In-Reply-To: <95248@nixpkgs.nixlore.dev>
References: <95248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95248#issuecomment-695827779
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the scattered notes but one more which I didn't mention

- gnome-settings-daemon (perhaps others)
  - needs to be patched to find `gnome-session-ctl` from `gnome-session`, ATM it expects it under its own libexecdir
