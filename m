From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: use config files in /etc/dbus-1/
Date: Fri, 29 Apr 2022 10:23:49 +0000
Message-ID: <170888.c1113149079@nixpkgs.nixlore.dev>
In-Reply-To: <170888@nixpkgs.nixlore.dev>
References: <170888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170888#issuecomment-1113149079
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I need to add an explicit dependency on the `dbus` package (it's currently in buildInputs), since that where the /etc/dbus-1/ files come from?
