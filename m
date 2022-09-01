From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Thu, 01 Sep 2022 20:59:11 +0000
Message-ID: <186548.c1234775435@nixpkgs.nixlore.dev>
In-Reply-To: <186548@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#issuecomment-1234775435
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs-vkcapture is 100% useless without it also being in the PATH or implicit layer dir.

If a plugin requires a certain binary or file to be present system-wide to be usable, the obs wrapper should come with those.

There is no scenario where a user would want the plugin in obs but not have the obs-vkcapture binary system-wide. Same goes for glcapture.
