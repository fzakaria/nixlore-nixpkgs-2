From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Fri, 12 May 2023 15:07:17 +0000
Message-ID: <231483.c1545892992@nixpkgs.nixlore.dev>
In-Reply-To: <231483@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#issuecomment-1545892992
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

May I ask why the deps list is required? My understanding was that fetching them being a FOD means that `depsHash` is everything that's needed, but that flutter apps need them because the sdk has additional stuff.
