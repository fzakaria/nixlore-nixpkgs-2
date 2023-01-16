From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 78 fonts: Fix build after #173430 changed postFetch semantics
Date: Mon, 16 Jan 2023 23:56:04 +0000
Message-ID: <211158.c1384680537@nixpkgs.nixlore.dev>
In-Reply-To: <211158@nixpkgs.nixlore.dev>
References: <211158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211158#issuecomment-1384680537
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think it is better to convert them to `stdenvNoCC.mkDerivation`...
