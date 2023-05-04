From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add program to update engine artifact hashes
Date: Thu, 04 May 2023 10:09:30 +0000
Message-ID: <228498.c1534467613@nixpkgs.nixlore.dev>
In-Reply-To: <228498@nixpkgs.nixlore.dev>
References: <228498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228498#issuecomment-1534467613
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works well for me, though I can't review the Rust code as I don't know the language.

Should this really be a passthru attribute on the Flutter derivation though? The other passthru attributes there are related to the specific derivation: `dart`, `sdk` and `buildFlutterApplication` all change when the main derivation changes.

I think this may be more appropriate in the `default.nix` set (`flutterPackages`)?
