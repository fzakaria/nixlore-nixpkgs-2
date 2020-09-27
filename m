From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: init at 0.5.0
Date: Sun, 27 Sep 2020 18:47:48 +0000
Message-ID: <97245.c699672736@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245#issuecomment-699672736
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From first glance it seems as if you have missed to pass the sha. If you leave it out, then `buoldMix` will operate in "no sandbox" mode and try to download anyway. Once you pass in a `sha256`, it will be FOD.
