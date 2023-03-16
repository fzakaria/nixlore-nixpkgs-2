From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add option to delay renewal untill after other units
Date: Thu, 16 Mar 2023 21:08:41 +0000
Message-ID: <221363.r1344715357@nixpkgs.nixlore.dev>
In-Reply-To: <221363@nixpkgs.nixlore.dev>
References: <221363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221363#pullrequestreview-1344715357
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] changes are backward compatible
- [x] ~~removed options are declared with `mkRemovedOptionModule`~~ n/a
- [x] ~~changes that are not backward compatible are documented in release notes~~ n/a
- [ ] module tests succeed on ARCHITECTURE
- [x] options types are appropriate
- [x] options description is set
- [ ] options example is provided
- [x] documentation affected by the changes is updated

##### Possible improvements

The options example is not provided, however the ACME documentation contains a full example of how to use this mechanism.
Maybe the documentation could be linked, I don't know how though, and I think this change is sufficient as-is.

##### Comments

lgtm

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
