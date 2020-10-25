From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: init at 1.1.1
Date: Sun, 25 Oct 2020 09:39:15 +0000
Message-ID: <100536.c716119329@nixpkgs.nixlore.dev>
In-Reply-To: <100536@nixpkgs.nixlore.dev>
References: <100536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100536#issuecomment-716119329
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I just tested this PR and it works great :+1: 

As mentioned in my previous comment, I had to add corectrl to my systemPackages in order to register the dbus config.

To be able to launch the helper without root, you'll need a running polkit-authentication-agent. That was not my case since I'm not using a full DE.
