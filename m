From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logstash: Add logstashJvmOptionsFile option
Date: Mon, 01 Nov 2021 21:39:59 +0000
Message-ID: <144123.c956659215@nixpkgs.nixlore.dev>
In-Reply-To: <144123@nixpkgs.nixlore.dev>
References: <144123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144123#issuecomment-956659215
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interface ( `lines` ) is a bit weird though, would have expected a `list`.

@makefu The `jvm.options` file format (link) also supports `# comments`, and the semantics of what happens when you give options repeatedly or duplicated doesn't seem specified in there. That's why I thought that sticking with the upstream representation (plain text file) might be the best approach.
