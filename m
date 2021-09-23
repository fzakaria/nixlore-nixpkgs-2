From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/discourse: add discourse.admin.skipCreate option
Date: Thu, 23 Sep 2021 14:00:57 +0000
Message-ID: <138852.c925843935@nixpkgs.nixlore.dev>
In-Reply-To: <138852@nixpkgs.nixlore.dev>
References: <138852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138852#issuecomment-925843935
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity - what's the use-case for this? Is it because you restore from a backup?

@talyz Yes, I'm migrating an existing instance which already has admin users. From a security perspective, I'd rather not have an admin password in my config permanently.
