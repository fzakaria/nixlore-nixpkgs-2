From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: disable SAE by default
Date: Tue, 28 Dec 2021 18:08:35 +0000
Message-ID: <152443.c1002223817@nixpkgs.nixlore.dev>
In-Reply-To: <152443@nixpkgs.nixlore.dev>
References: <152443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152443#issuecomment-1002223817
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and we should instead make the user set this value explicitly

Though most users probably don't care and shouldn't need to know about key management protocols (as explicited by the original issue reporter).

If we decide to officially drop support for old hardware by requiring PMF by default, that's fine I guess. However, I don't think expecting users to configure these details is a good idea.
