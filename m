From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: disable Windows font variants (by default)
Date: Tue, 14 Jul 2020 07:58:42 +0000
Message-ID: <93051.c658032504@nixpkgs.nixlore.dev>
In-Reply-To: <93051@nixpkgs.nixlore.dev>
References: <93051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93051#issuecomment-658032504
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, technically one could install and use Nix on windows. So, unless there is a large decrease in closure size I wouldn't just remove it. Maybe put it behind a guard like `enableWindowsFonts`.
