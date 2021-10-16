From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.75 -> 0.2.78
Date: Sat, 16 Oct 2021 18:07:10 +0000
Message-ID: <141488.c944971152@nixpkgs.nixlore.dev>
In-Reply-To: <141488@nixpkgs.nixlore.dev>
References: <141488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141488#issuecomment-944971152
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasm-bindgen-cli's tests doesn't work outside the repository, should I keep it this way or do `fetchCrate` with `doCheck = false;` or try to patch the tests, which wouldn't be trivial, but it would be smaller than the current path
