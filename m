From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Tue, 02 Jan 2024 22:44:59 +0000
Message-ID: <259122.c1874653969@nixpkgs.nixlore.dev>
In-Reply-To: <259122@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#issuecomment-1874653969
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe Scrumplex's suggestion was already applied, though perhaps you mean removing `shellWrapper` and always adding `makeWrapper`. I think it would be fine to do so, the performance impact is minimal and it would clean up the wrapper.
