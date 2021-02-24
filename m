From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Wed, 24 Feb 2021 22:29:14 +0000
Message-ID: <113958.r597991184@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#pullrequestreview-597991184
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested this, but it LGTM. I probably won't be deploying 21 to any of my instances in the next month or two for reasons, though. So maybe people that actually run and plan on running this should review this.

We might want to package https://github.com/nextcloud/notify_push at some point and add options to the module for it. I might do that when upgrading our instances, although that might only be in a few months.
