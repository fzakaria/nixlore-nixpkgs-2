From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colloid: init at 2022-05-15
Date: Mon, 28 Aug 2023 05:09:32 +0000
Message-ID: <173069.r1597433752@nixpkgs.nixlore.dev>
In-Reply-To: <173069@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069#pullrequestreview-1597433752
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should be updated to the latest version, rebased, and consist of two commits:
1. `maintainers: add <handle>`
2. `colloid-gtk-theme: init at <version>`

Upstream states that it also depends on https://github.com/vinceliuice/Colloid-icon-theme, so you will probably need a third commit before the gtk-theme commit: `colloid-icon-theme: init at <version>` and to add `colloid-icon-theme` to `buildInputs`.
