From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Fri, 26 Jul 2024 14:51:09 +0000
Message-ID: <253154.c2252934442@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-2252934442
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to do with `format = wheel`.

Should we set `pyproject = false` and add `wheelUnpackHook` and `pypaInstallHook` to `nativeBuildInputs` for each package?
