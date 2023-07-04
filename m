From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Tue, 04 Jul 2023 08:41:44 +0000
Message-ID: <241313.c1619806527@nixpkgs.nixlore.dev>
In-Reply-To: <241313@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#issuecomment-1619806527
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither `python3Packages.molecule,python3Packages.molecule-plugins: init at 5.1.0,23.4.1` nor `python3Packages.molecule: init at 5.1.0, python3Packages.molecule-plugins: init at 23.4.1` as a commit message worked for ofborg to find changed paths :thinking:. Guess I'll need to split them.

@Et7f3 could you please link to the place where this clang attribute you are talking about is defined? I think I've implemented something similar to what you are describing. If one installs `molecule`, it will pull `molecule-plugins` by default, but there is a possibility to override this behaviour with `molecule.override { withPlugins = false; }` if I understand Nix correctly :smile:.
