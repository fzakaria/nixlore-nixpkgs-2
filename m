From: "akaihola" <akaihola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DisplayLink prevents suspend
Date: Wed, 22 Dec 2021 09:34:42 +0000
Message-ID: <151706.c999427134@nixpkgs.nixlore.dev>
In-Reply-To: <151706@nixpkgs.nixlore.dev>
References: <151706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151706#issuecomment-999427134
X-GitHub-Login: akaihola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Annoyingly, I can't reproduce this now. I definitely did have this behavior a week ago, and I did see the `pre-sleep-start` script hanging by inspecting the system with a `sleep 10 ; <commands to poke around the system>` just before trying to suspend, and removing the DisplayLink driver did fix suspending.
