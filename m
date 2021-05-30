From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] skytemple: init at 1.2.3
Date: Sun, 30 May 2021 19:48:13 +0000
Message-ID: <124977.c851051624@nixpkgs.nixlore.dev>
In-Reply-To: <124977@nixpkgs.nixlore.dev>
References: <124977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977#issuecomment-851051624
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to enable optional `eventserver` and `discord` features because the upstream recommends enabling those: the installation instructions say to use `pip install --upgrade skytemple[eventserver,discord]`, and the dependencies required by those features are tiny, so why not. Also applied suggestions provided by SuperSandro2000 and  r-rmcgibbo.
