From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: pass dependencies as environment variables
Date: Thu, 12 Jan 2023 15:20:47 +0000
Message-ID: <209562.c1380553595@nixpkgs.nixlore.dev>
In-Reply-To: <209562@nixpkgs.nixlore.dev>
References: <209562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209562#issuecomment-1380553595
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makes sense to me, thanks.
> 
> Would you be interested in adding a Hometown package to Nixpkgs? We could then add a `services.mastodon.package` option to allow users easily to use Hometown instead of upstream Mastodom.

Yep, I'd be happy to! Since it'd be an override of the existing Mastodon package, any suggestions on how to lay it out? Is it an issue to create `pkgs/servers/hometown/` and put everything there, but use `mastodon.override` to define the package?
