From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cannelloni: move cmake to nativeBuildInputs
Date: Mon, 12 Jun 2023 15:21:45 +0000
Message-ID: <237358.c1587560624@nixpkgs.nixlore.dev>
In-Reply-To: <237358@nixpkgs.nixlore.dev>
References: <237358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237358#issuecomment-1587560624
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nativeBuildInputs`' setup hooks are executed, also having cmake in `buildInputs` might break cross compilation
