From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.38.3 -> 1.38.4
Date: Fri, 07 Apr 2023 13:24:08 +0000
Message-ID: <225135.c1500286417@nixpkgs.nixlore.dev>
In-Reply-To: <225135@nixpkgs.nixlore.dev>
References: <225135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225135#issuecomment-1500286417
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This tailscale update in and of itself will do nothing to resolve the CVEs

Yup I realised that soon after checking the changelog I've linked, hence the decision to mark this PR as draft since I wasn't sure if we should wait for those changes to reach master.

> Since 22.11 is on 1.19.6 it is probably easier to update that to 1.19.8 instead of 1.20.3 as that version is also fixed

Someone will need to backport the updates to 22.11 I suppose.
