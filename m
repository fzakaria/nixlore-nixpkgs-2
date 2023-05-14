From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 3.5.1 -> 3.5.2
Date: Sun, 14 May 2023 11:52:49 +0000
Message-ID: <231807.r1425537085@nixpkgs.nixlore.dev>
In-Reply-To: <231807@nixpkgs.nixlore.dev>
References: <231807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231807#pullrequestreview-1425537085
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` built everything successfully. I tested each of the packages (except for the `.dev` ones, I wasn’t sure how to test those), and they all worked. All I really did with `godot-headless` and `godot-server` is run them with `--version`, but I did use `godot` to export a 2D game, and that game ran fine with the binary provided by `godot-export-templates`.

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
