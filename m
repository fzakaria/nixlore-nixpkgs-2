From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azuredatastudio crash / dependency
Date: Wed, 12 Feb 2025 20:40:37 +0000
Message-ID: <225989.c2654795226@nixpkgs.nixlore.dev>
In-Reply-To: <225989@nixpkgs.nixlore.dev>
References: <225989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225989#issuecomment-2654795226
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue in NixOS 24.11, I also see it with the "Open" dialog, and the workaround of running with `XDG_DATA_DIRS="$GSETTINGS_SCHEMAS_PATH"` also worked for me.
