From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 4.0 -> 4.0.1
Date: Tue, 27 Jul 2021 16:09:17 +0000
Message-ID: <130738.c887642529@nixpkgs.nixlore.dev>
In-Reply-To: <130738@nixpkgs.nixlore.dev>
References: <130738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130738#issuecomment-887642529
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both 4.0 and 4.0.1 fail miserably on startup with: java.lang.NullPointerException: Cannot invoke "String.length()" because "this.JNa" is null. 
@Isti115 does it run for you? 3.3.7 works like a charm.
