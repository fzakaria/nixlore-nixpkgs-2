From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwedid: init at 0.3.2
Date: Sat, 15 Jul 2023 17:24:48 +0000
Message-ID: <237942.c1636832129@nixpkgs.nixlore.dev>
In-Reply-To: <237942@nixpkgs.nixlore.dev>
References: <237942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237942#issuecomment-1636832129
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No no @Janik-Haag, please keep the module.
@yu-re-ka suggested removing the `package` option (`package = lib.mkPackageOptionMD pkgs "rwedid" { };`) specifically. Not the module in itself.

I think there is just a misunderstanding here.
