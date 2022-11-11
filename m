From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 11 Nov 2022 12:31:02 +0000
Message-ID: <195231.c1311643322@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#issuecomment-1311643322
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The deployment still uses 0.19.1.

Let's wait until the frontend update got merged, that should fix the problem.

> The redirect url is way off.

I'm afraid there's no way around that. The desktop app spins up a local server to serve frontend files, a redirect back from the provider has to happen there.
