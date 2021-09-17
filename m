From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add option to configure monitors.xml
Date: Fri, 17 Sep 2021 20:39:45 +0000
Message-ID: <107850.c922068545@nixpkgs.nixlore.dev>
In-Reply-To: <107850@nixpkgs.nixlore.dev>
References: <107850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107850#issuecomment-922068545
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@isobit it would be unexpected for a reboot is necessary unless it it documented. For this reason the tmpfile.rules system is not ideal. Often you'll see an ExecPreStart populating this directory with content. You'll also see the usage of serviceConfig.StateDirectory.
