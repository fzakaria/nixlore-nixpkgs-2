From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid symlinking to /bin when building singularity containers (or warn on clashes)
Date: Tue, 14 Jul 2020 22:13:58 +0000
Message-ID: <93122.c658439933@nixpkgs.nixlore.dev>
In-Reply-To: <93122@nixpkgs.nixlore.dev>
References: <93122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93122#issuecomment-658439933
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good idea, it's a cleaner solution. However, changing to path manipulation won't really change the masking situation, the order will still matter.
