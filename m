From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Thu, 21 Sep 2023 02:05:35 +0000
Message-ID: <253428.r1636739646@nixpkgs.nixlore.dev>
In-Reply-To: <253428@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#pullrequestreview-1636739646
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Clean work!

The migration approach is unusual. It would be great to follow up by creating some kind of `mkRenamedAttrsOptionModule` to solve this for everyone. I don't think it poses any risks to merge it as-is, though.

I don't use `tsm-client` and I don't know how to test it, but code changes LGTM.

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
