From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Mon, 13 Nov 2023 16:13:57 +0000
Message-ID: <251950.c1808479342@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1808479342
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to pushed an update to 4.2.1 and my solution for the `mastodon-streaming` problem.

This will break setups, that use a remote nginx instance and will require changes to all setups, that have `services.mastodon.configureNginx = false`. My goal was to warn people using these setups as best as possible through the release notes and by removing the `services.mastodon.streamingPort` option. But I'm not willing to put in more time to fix the situation.

I seriously believe that the Mastodon module is suffering from feature creep and that we support too many use cases.

Thanks for the update script improvement, @teutat3s.
