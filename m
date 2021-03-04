From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minidlna: add startupDelay option
Date: Thu, 04 Mar 2021 09:43:42 +0000
Message-ID: <114581.c790480317@nixpkgs.nixlore.dev>
In-Reply-To: <114581@nixpkgs.nixlore.dev>
References: <114581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114581#issuecomment-790480317
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip. I tested it now and it works. The problem was `nofail` option with the mount point, so `RequiresMountsFor` is necessary. I realized this is a atypical problem so I am closing the issue.
