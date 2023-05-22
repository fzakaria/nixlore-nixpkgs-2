From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Mon, 22 May 2023 13:27:33 +0000
Message-ID: <229718.c1557223152@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1557223152
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is broken for me on staging still, but I can at least confirm that the `emscriptenPackages` all build locally on this branch using `nix-build`. This also fixes an unrelated issue where `libxml2`'s emscripten packages was broken on darwin due to an incorrect extension.
