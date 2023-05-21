From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra,ghidra-bin: update to 10.3
Date: Sun, 21 May 2023 19:07:58 +0000
Message-ID: <232882.c1556263542@nixpkgs.nixlore.dev>
In-Reply-To: <232882@nixpkgs.nixlore.dev>
References: <232882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232882#issuecomment-1556263542
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked broken on Darwin.

From what I understand, the darwin build does not require the same Gradle dependencies. Maybe someone could contribute a patch for `ghidra.deps` with a correct `outputHash`.
