From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: init at 0.8.3
Date: Fri, 21 Jul 2023 18:43:54 +0000
Message-ID: <241587.c1646104833@nixpkgs.nixlore.dev>
In-Reply-To: <241587@nixpkgs.nixlore.dev>
References: <241587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241587#issuecomment-1646104833
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, need to add 
```nix
meta.mainProgram = "lutgen";
```
