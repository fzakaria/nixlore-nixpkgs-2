From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb: use ffmpeg instead of ffmpeg_3
Date: Thu, 27 May 2021 15:59:46 +0000
Message-ID: <123487.c849752095@nixpkgs.nixlore.dev>
In-Reply-To: <123487@nixpkgs.nixlore.dev>
References: <123487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123487#issuecomment-849752095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch I would rather remove it completely since the module already uses gerbera by default. We could keep it marked as insecure in 21.05 but remove it from master.
