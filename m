From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow ExecStartPre additions
Date: Thu, 09 Feb 2023 06:55:40 +0000
Message-ID: <215407.c1423721637@nixpkgs.nixlore.dev>
In-Reply-To: <215407@nixpkgs.nixlore.dev>
References: <215407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215407#issuecomment-1423721637
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this guarantee that a user-specified `ExecStartPre` is inserted after the one coming from the NixOS module?

Users can use `lib.mkBefore` and `lib.mkAfter` to get the desired ordering.
