From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Fri, 15 Sep 2023 16:34:33 +0000
Message-ID: <254798.c1721555402@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1721555402
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ran a grep on ~200K Nix store paths from a full Hydra evaluation - here are the results: https://gist.github.com/delroth/a49ce318c4a2c28ec3d7c8bc4adb9b61

Let's start categorizing that a bit and translating it into trackable tasks :) I've already listed all the SkiaSharp dependents. A few other categories I see:
- CEF users
- Vendored Electron users
- Qt libs
- Flutter
- Go binaries (e.g. mautrix-whatsapp, but not sure what package the dep is coming from)
