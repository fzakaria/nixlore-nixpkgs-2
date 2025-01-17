From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 17 Jan 2025 12:12:43 +0000
Message-ID: <195231.c2598233792@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#issuecomment-2598233792
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your suggestions!

> On another note, since we do have a monorepo it might be an okay to `passthru` the `src` and `version` in order to not have to bump the version and hash of both `vikunja` and `vikunja-desktop`. Any opinions on this idea?

I like that idea, also because then we can update the desktop and server packages in one go.
