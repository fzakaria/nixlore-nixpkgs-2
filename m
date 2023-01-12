From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-beta: 5.0-17269 -> 5.0-17995
Date: Thu, 12 Jan 2023 21:14:39 +0000
Message-ID: <207394.c1381001218@nixpkgs.nixlore.dev>
In-Reply-To: <207394@nixpkgs.nixlore.dev>
References: <207394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207394#issuecomment-1381001218
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a way to work around the Qt 6 problem by setting an environment variable (see upstream bug report linked above). Any thoughts to adding that through makeWrapper / wrapProgram?
