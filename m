From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: mkRemovedOptionModule: warning instead of error
Date: Thu, 22 Oct 2020 18:15:39 +0000
Message-ID: <101408.c714671171@nixpkgs.nixlore.dev>
In-Reply-To: <101408@nixpkgs.nixlore.dev>
References: <101408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101408#issuecomment-714671171
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion seems intentionally added by @globin in b08b0bcbbec77046e5a7082177cedc12fbf1dc6c. An alternative would be to do a custom solution in `dbus.nix`?
