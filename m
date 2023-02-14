From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/licenses: default is too permissive
Date: Tue, 14 Feb 2023 22:11:10 +0000
Message-ID: <209364.c1430443250@nixpkgs.nixlore.dev>
In-Reply-To: <209364@nixpkgs.nixlore.dev>
References: <209364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209364#issuecomment-1430443250
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the "issue", I suggest new attrs:

`meta.inputLicenses` to the licenses of input sources (e.g. aegisub is BSD)

`meta.outputLicenses` to the licenses of outputs (e.g. aegisub links to GPL libraries)

https://github.com/NixOS/nixpkgs/issues/216571
