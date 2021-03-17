From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: read access to /etc/shadow for group shadow
Date: Wed, 17 Mar 2021 17:29:08 +0000
Message-ID: <116644.r614601034@nixpkgs.nixlore.dev>
In-Reply-To: <116644@nixpkgs.nixlore.dev>
References: <116644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116644#pullrequestreview-614601034
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

This is also consistent with the Ubuntu docs in the issue linked in the PR that introduced this (https://wiki.debian.org/SystemGroups#Groups_without_an_associated_user): "shadow: /etc/shadow is readable by this group. Some programs that need to be able to access the file are SETGID shadow."

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
