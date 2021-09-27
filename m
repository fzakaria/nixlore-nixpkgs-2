From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Mon, 27 Sep 2021 17:42:58 +0000
Message-ID: <139222.c928105093@nixpkgs.nixlore.dev>
In-Reply-To: <139222@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#issuecomment-928105093
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the suggested changes :+1: 

> I build ryujinx with nix-build . -A ryujinx --option repeat 3 and it failed to produce identical output. Well, it's also non-deterministic on master so this issue may not be related to this PR.

Huh, that's odd, I thought it was deterministic. I'll look into this, though for now I think this PR be fine seeing how it happens on master as well.
