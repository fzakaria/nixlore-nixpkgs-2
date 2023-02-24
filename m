From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: improve default settings
Date: Fri, 24 Feb 2023 10:05:16 +0000
Message-ID: <139988.c1443394549@nixpkgs.nixlore.dev>
In-Reply-To: <139988@nixpkgs.nixlore.dev>
References: <139988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139988#issuecomment-1443394549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also set ``programs.less.enable = lib.mkForce false``.

Also it seems like you are one of the first persons that stumbles upon this so generally this seems to be a good default that works for the wast majority of people.

> Is it common to modify programs in this way? Or is it just less?

NixOS has generally reasonable defaults especially around web services where insecure and dangerous default settings are just changed. I can't comment in the case of less if would make more sense to change something here because I have all the less bels and whistles on.
