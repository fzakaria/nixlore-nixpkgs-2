From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 16 Oct 2023 09:22:31 +0000
Message-ID: <231065.c1764069639@nixpkgs.nixlore.dev>
In-Reply-To: <231065@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#issuecomment-1764069639
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So do we need to use `ferretdb` for this service ? Wouldn't it be more modular to have an option so the user can provide their mongodb compatible database url ? This way the user can choose between `ferretdb` and `mongodb`, and could also choose to have the database be remote ?
