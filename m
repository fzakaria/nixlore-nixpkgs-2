From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add RAILS_ROOT to mastodon-env
Date: Sat, 19 Feb 2022 15:42:41 +0000
Message-ID: <160910.c1046045783@nixpkgs.nixlore.dev>
In-Reply-To: <160910@nixpkgs.nixlore.dev>
References: <160910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160910#issuecomment-1046045783
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use mastodon-env like this:

```
$ sudo -su mastodon

$ cd

$ mastodon-env tootctl --help
```

This way I never run into your isse. The solution makes sense to me, thanks!
