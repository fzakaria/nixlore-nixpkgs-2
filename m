From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Tue, 02 Jan 2024 22:47:51 +0000
Message-ID: <259122.c1874656063@nixpkgs.nixlore.dev>
In-Reply-To: <259122@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#issuecomment-1874656063
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe Scrumplex's suggestion was already applied, though perhaps you mean removing shellWrapper and always adding makeWrapper

my mistake, that is what i meant. i think this is important to reiterate:

> If any future reader wants to understand what lib.optional shellWrapper makeWrapper does, it's just gonna lead them to withWaylandGLFW anyway. I don't think it helps much with readability, but rather convolutes the derivation with extra assertions like these.
