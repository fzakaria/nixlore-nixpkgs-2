From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 30 Oct 2020 16:37:40 +0000
Message-ID: <97372.c719661191@nixpkgs.nixlore.dev>
In-Reply-To: <97372@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#issuecomment-719661191
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 15:52 29.10.20, 0x4A6F wrote:
> @0x4A6F commented on this pull request.
> Doesn't seem to work without `authentication` set and `db-host = "/run/postgresql/";`.
> Seems with these settings promscale is started before postgres is up.

I got it working while trying to deploy it to a server. Unfortunately I
didn't continue that route as it was insisting on being superuser on my
postgres server.
