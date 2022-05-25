From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.8.1 -> 2.9.0
Date: Wed, 25 May 2022 05:41:02 +0000
Message-ID: <174359.c1136750291@nixpkgs.nixlore.dev>
In-Reply-To: <174359@nixpkgs.nixlore.dev>
References: <174359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174359#issuecomment-1136750291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script is currently broken – `update-source-version --system` only works for systems you are able to build, see https://github.com/NixOS/nixpkgs/pull/170812/files for a workaround.
