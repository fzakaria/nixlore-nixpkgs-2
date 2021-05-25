From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Nikola: disable failing test
Date: Tue, 25 May 2021 19:00:53 +0000
Message-ID: <124320.r668242829@nixpkgs.nixlore.dev>
In-Reply-To: <124320@nixpkgs.nixlore.dev>
References: <124320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124320#pullrequestreview-668242829
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you'll need to remove `broken = stdenv.isDarwin;` from meta
