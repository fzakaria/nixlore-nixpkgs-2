From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: passthrough CHROME_WRAPPER environment variable
Date: Wed, 19 Jan 2022 19:36:00 +0000
Message-ID: <155430.r857260540@nixpkgs.nixlore.dev>
In-Reply-To: <155430@nixpkgs.nixlore.dev>
References: <155430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155430#pullrequestreview-857260540
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! Given the circumstances this looks rather elegant to me tbh :)

There's just the problem that `$exe` is still points to a Nix store path that will eventually be GCed. I've briefly tried using a relative path and that seems to work. Could you test if it works for your use-case as well?
