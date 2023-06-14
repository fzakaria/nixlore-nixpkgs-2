From: "tdillenburg" <tdillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_could_not_dynamically_open_plugin_file_=E2=80=A6_lib?= =?utf-8?q?nix=5Fdoc=5Fplugin.so?=
Date: Wed, 14 Jun 2023 23:08:04 +0000
Message-ID: <237637.c1592107887@nixpkgs.nixlore.dev>
In-Reply-To: <237637@nixpkgs.nixlore.dev>
References: <237637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237637#issuecomment-1592107887
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @kirillrdy. It worked perfectly. I didn't know nix kept a static version of files and that I could simply replace it. Without the plugin-files line nixos-rebuild worked. 

@lf-, it's weird because I had nix-doc for a long time in my config but it just "broke" now. Well, I'm not sure why it broke, but the workarround worked. Thanks!
