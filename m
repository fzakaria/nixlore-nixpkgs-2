From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] discourse: 2.7.5 -> 2.7.7, plugin updates and fixes
Date: Fri, 13 Aug 2021 17:21:39 +0000
Message-ID: <133611.c898609767@nixpkgs.nixlore.dev>
In-Reply-To: <133611@nixpkgs.nixlore.dev>
References: <133611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133611#issuecomment-898609767
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the `update.py` script able to package the initial versions of plugins now. With this, all you have to do to bootstrap a new plugin is add it to the list in the `update-plugins` function. I've also added handling of existing `gems` directories in plugin repos and made the plugin platform removal cover the plugin lock files as well.
