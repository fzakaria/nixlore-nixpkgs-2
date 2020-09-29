From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdm: The Dark Mod fails to start on NixOS 20.09
Date: Tue, 29 Sep 2020 05:15:13 +0000
Message-ID: <98936.c700431332@nixpkgs.nixlore.dev>
In-Reply-To: <98936@nixpkgs.nixlore.dev>
References: <98936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98936#issuecomment-700431332
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to have NixOS stable not break when upstream changes?

Either:
(a) NixOS stable should include the TDM assets (in which case tdm_update is not needed)
(b) pkgs.tdm becomes solely a shim to grab assets from the TDM assets, so it doesn't matter which version of pkgs.tdm is used.
