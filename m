From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: fix start services
Date: Wed, 26 Oct 2022 12:19:21 +0000
Message-ID: <197893.r1156395611@nixpkgs.nixlore.dev>
In-Reply-To: <197893@nixpkgs.nixlore.dev>
References: <197893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197893#pullrequestreview-1156395611
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you replace all occurences of

```nix
if bool then [ "bla" ] else []
```

with

```nix
lib.optional bool "bla"
```

?
