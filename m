From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helvum: build broken on unstable
Date: Sun, 25 Jul 2021 17:43:37 +0000
Message-ID: <131498.c886235331@nixpkgs.nixlore.dev>
In-Reply-To: <131498@nixpkgs.nixlore.dev>
References: <131498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131498#issuecomment-886235331
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it the same error? Could be that the bindings need an upgrade to support the newer version of pipewire because of changed APIs. Then that would be a bug in the pipewire-sys crate.
