From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams-for-linux: JavaScript TypeError "properties of undefined (reading 'play')"
Date: Thu, 09 Mar 2023 01:23:19 +0000
Message-ID: <215593.c1461121716@nixpkgs.nixlore.dev>
In-Reply-To: <215593@nixpkgs.nixlore.dev>
References: <215593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215593#issuecomment-1461121716
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest method to test is probably `nix --extra-experimental-features 'nix-command flakes' run github:NixOS/nixpkgs/refs/pull/219393/merge#teams-for-linux` when the teams-for-linux client isn't already running. That builds and runs the package from that PR
