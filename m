From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{github,nix-thunk}: Fix
Date: Wed, 15 Dec 2021 23:34:57 +0000
Message-ID: <150635.c995299127@nixpkgs.nixlore.dev>
In-Reply-To: <150635@nixpkgs.nixlore.dev>
References: <150635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150635#issuecomment-995299127
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I am sorry. We currently haven‘t optimized the infrastructure for backports. We currently don‘t regenerate the file on stable. If possible you need to manually only cherry-pick the changes you want for the file, if you used the regenerate feature.
