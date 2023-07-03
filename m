From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gitrs: init at 0.3.6
Date: Mon, 03 Jul 2023 13:39:22 +0000
Message-ID: <238858.rc1250911824@nixpkgs.nixlore.dev>
In-Reply-To: <238858.rc1242348612@nixpkgs.nixlore.dev>
References: <238858@nixpkgs.nixlore.dev> <238858.rc1242348612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238858#discussion_r1250911824
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gitrs/default.nix b/pkgs/tools/misc/gitrs/default.nix

Uhhm could you please remove that _floxdev_ comment as well and place `cargoHash` below `src` instead of `buildInputs`?

(See the patch I originally commented)

Thank you!
