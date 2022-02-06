From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Fix format of /tmp mount options
Date: Sun, 06 Feb 2022 15:42:09 +0000
Message-ID: <157512.r874053890@nixpkgs.nixlore.dev>
In-Reply-To: <157512@nixpkgs.nixlore.dev>
References: <157512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157512#pullrequestreview-874053890
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Though I wonder if we should better address this (also) on a more general level by flattening the list even if anyone (including user config) specifies a list in similar NixOS options.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
