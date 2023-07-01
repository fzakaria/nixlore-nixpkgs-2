From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: fix plymouth-quit bootup error message
Date: Sat, 01 Jul 2023 06:37:37 +0000
Message-ID: <240792.r1508310456@nixpkgs.nixlore.dev>
In-Reply-To: <240792@nixpkgs.nixlore.dev>
References: <240792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240792#pullrequestreview-1508310456
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

(As a side note, the existing code that's being fixed here seems quite weird to me. Just because GDM makes it redundant doesn't mean we don't want `plymouth-quit.service` pulled into multi-user.target... Maybe I'll open a separate issue about this.)

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
