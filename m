From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Mon, 13 Dec 2021 23:39:34 +0000
Message-ID: <150595.c993011828@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#issuecomment-993011828
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional googling suggests that this metadata issue means that `sip-install` needs additional flags or configuration to run successfully. Will keep looking into it. The same issue applies even when falling back to build 2.11.5 with the toml, so it’s something with my config and not with the new version.
