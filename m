From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_15 requires granting permissions on schema public, ensureUsers insufficient
Date: Mon, 06 Nov 2023 18:16:09 +0000
Message-ID: <216989.c1795805585@nixpkgs.nixlore.dev>
In-Reply-To: <216989@nixpkgs.nixlore.dev>
References: <216989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216989#issuecomment-1795805585
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and I think it's a bad idea because it expands on the ensure anti-pattern.

I have a proposal lying around that will require a bit of polishing, but I'd submit it tonight.
