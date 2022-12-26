From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 26 Dec 2022 08:52:32 +0000
Message-ID: <206995.c1365008190@nixpkgs.nixlore.dev>
In-Reply-To: <206995@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#issuecomment-1365008190
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And thankfully ``typing-extensions`` being in ``propagatedBuildInputs`` does make sure it's in ``PYTHONPATH``, I'm just not sure what to do outside of nixpkgs... It's a pain to have to define ``PYTHONPATH`` and then call ``${torch}/bin/torchrun``...
