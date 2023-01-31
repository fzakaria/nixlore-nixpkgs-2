From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Tue, 31 Jan 2023 22:56:52 +0000
Message-ID: <206559.c1411183324@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1411183324
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed the NixOS tests at https://github.com/NixOS/nixpkgs/commit/5a9d6a9832241a1d6c171d77357d91d01c523eb0

However, I had to replace several waits for windows with sleeps, which is unfortunate. If anybody knows a better way to get this working, that’d be great!
