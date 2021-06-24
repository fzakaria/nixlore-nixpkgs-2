From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: Fix plugin support
Date: Thu, 24 Jun 2021 18:00:37 +0000
Message-ID: <127931.c867842740@nixpkgs.nixlore.dev>
In-Reply-To: <127931@nixpkgs.nixlore.dev>
References: <127931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127931#issuecomment-867842740
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpausp Oh, right, Discourse installs Ruby dependencies automatically, but can't do so for us. I've extended the plugin support to include packages with Ruby dependencies now and packaged a few plugins. It needs more documentation and the plugin packages needs updating and metadata, but it should be enough to discuss the approach. I've tested and made sure the `discourse-github` plugin now works (at least it's able to permalink).
