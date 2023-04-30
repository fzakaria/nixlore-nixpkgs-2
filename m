From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] syncthing: add support for untrusted devices
Date: Sun, 30 Apr 2023 20:24:51 +0000
Message-ID: <205653.c1529131638@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653#issuecomment-1529131638
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus @Xyz00777 On second sight: I can probably "rebase" this PR on top of `syncthing.settings`, syncthing is lax about what keys are present in the configuration file and will silently ignore the `encryptionPasswordFile` with a path in it... I just don't know if it's possible to nest this under `syncthing.settings.folders` again since it's freeform
