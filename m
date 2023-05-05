From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 22:54:48 +0000
Message-ID: <229159.c1536871225@nixpkgs.nixlore.dev>
In-Reply-To: <229159@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#issuecomment-1536871225
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good to me (I'm okay with a commiter reverting this). Breaking changes (even with assertions) seem to not be a good idea right now.

EDIT: I just wonder if we'll break nixos-unstable people's setup with a revert.
