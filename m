From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flamp: init at 2.2.07
Date: Thu, 01 Jun 2023 04:59:08 +0000
Message-ID: <234613.c1571339404@nixpkgs.nixlore.dev>
In-Reply-To: <234613@nixpkgs.nixlore.dev>
References: <234613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234613#issuecomment-1571339404
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems input is acceptable too.
(While we might be able to reduce `buildInputs`, the other related packages seem to have some implicit requirements. Only the user would know which libraries are really needed.)

Looking at other packages, maybe `gettext` should be in nativeBuildInputs.
