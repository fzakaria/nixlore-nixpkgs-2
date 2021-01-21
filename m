From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fly: 6.7.2 -> 6.7.3
Date: Thu, 21 Jan 2021 09:00:58 +0000
Message-ID: <109810.c764486755@nixpkgs.nixlore.dev>
In-Reply-To: <109810@nixpkgs.nixlore.dev>
References: <109810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109810#issuecomment-764486755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog
```
🚨 Breaking
[6.7.x] Bump dex to 2.27.0 (#6371) @taylorsilva 🔗
Bump Dex to 2.27.0 which fixes a vulnerability in the go XML library
This is only a breaking change for the OIDC connector when the downstream provider returns a preferred_username claim
Previously, the preferred_username claim would be ignored in favor of the --oidc-user-name-key concourse auth flag.
Now, the preferred_username claim takes precedence so its value will be used as concourse OIDC username.
✈️ Features
Allow underscore in identifiers (#6389) @aoldershaw 🔗
🐞 Bug Fixes
Fix auth bug (#6396) @evanchaoli 🔗
Fix an authorization bug, when a user has multiple roles in a team, then it may randomly hit "forbidden" error. Backport of #6368.

Add missing --team to fly set-pipeline: (#6406) @evanchaoli 🔗
Fixed a bug of fly set-pipeline where --team option was missing in the prompted unpause pipeline command. Backport of #6336.
```
