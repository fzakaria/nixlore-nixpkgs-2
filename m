From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Tue, 25 Jul 2023 06:22:36 +0000
Message-ID: <245269.c1649195291@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1649195291
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this, I've started working on bumping rstudio too but haven't had time to finish yet. Your patch for node won't work as it doesn't resolve yarn being called during the build process. I started on this but haven't completed it:

https://github.com/jbedo/nixpkgs/commit/0ccf0a2a910f79e608fe77ac254e98cdb2913022#diff-66342e98cded6365b6717795595bb0560b71413063d178eef1f343fdd7547925

@b-rodrigues fyi
