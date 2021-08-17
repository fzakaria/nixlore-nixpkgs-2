From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Webex Client for Linux
Date: Tue, 17 Aug 2021 07:16:07 +0000
Message-ID: <122744.c900055305@nixpkgs.nixlore.dev>
In-Reply-To: <122744@nixpkgs.nixlore.dev>
References: <122744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122744#issuecomment-900055305
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/122796, audio is good for me, but it seems you can't share your screen - maybe they hadn't introduced that feature in 41.5? 

The latest version doesn't work for me - the installation completes but running the binary doesn't do anything.

EDIT:

So it seems that the "share your screen" button does not appear because I'm running on Wayland, [which they apparently don't support](https://community.cisco.com/t5/webex-meetings-and-webex-app/does-screen-sharing-work-on-linux-client/m-p/4432383).

EDIT 2: the binary starts up correctly sometimes, and sometimes exits without doing anything. Relaunching it until it starts has worked ok though
