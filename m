From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Wed, 28 Dec 2022 16:00:19 +0000
Message-ID: <208029.c1366755339@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029#issuecomment-1366755339
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this adds things to `PATH` instead, `buildInputs` doesn't work for this purpose: https://github.com/NixOS/nixpkgs/pull/207759#discussion_r1057011662

this is more similar to `runtimeInputs` for `writeShellApplication`, but I named it differently to not confuse it with vim `runtimepath`. open for suggestions for the name
