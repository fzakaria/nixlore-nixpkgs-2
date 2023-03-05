From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linphone: Looking for sounds at wrong location
Date: Sun, 05 Mar 2023 21:58:13 +0000
Message-ID: <219555.c1455219343@nixpkgs.nixlore.dev>
In-Reply-To: <219555@nixpkgs.nixlore.dev>
References: <219555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219555#issuecomment-1455219343
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked again and the path works:

/nix/store/mabwsj3cl2cssapmpj3v2695d7l8q8mf-linphone-desktop-5.0.8/share/sounds/linphone/rings/oldphone-mono.wav

The issue was that there is a specific "ringer device" where the ringtone is played.
