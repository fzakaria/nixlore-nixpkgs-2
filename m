From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Fri, 28 Apr 2023 15:56:52 +0000
Message-ID: <227125.c1527768684@nixpkgs.nixlore.dev>
In-Reply-To: <227125@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#issuecomment-1527768684
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you: I would never have managed to write that :sweat_smile:  (well, I will be able to in due time)

Anyway, it works!

I uninstalled both the plugin and sdkman from my home, reinstalled sdkman via that shell and (after restarting the shell, but that's expected) `sdk list java` would list the available java packages as expected.
