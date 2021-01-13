From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Wed, 13 Jan 2021 00:22:30 +0000
Message-ID: <109133.c759120869@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-759120869
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against merging this as is, as it changes the de-facot default, even though the default is broken, as you've pointed out.

Although I don't really know what the best solution would be, either. We could always go the "a documented bug isn't a bug" route and just add something to the release notes saying "Firefox DRM was mistakenly enabled by default, because the option to disable it, which was and is set to false, was broken. That option was fixed and now it is actually disabled by default. To re-enable it, put this (overlay, whatever, something, idk) into your configuration."
