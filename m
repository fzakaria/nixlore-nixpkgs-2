From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_4_9: remove
Date: Thu, 10 Nov 2022 12:14:52 +0000
Message-ID: <200218.c1310195878@nixpkgs.nixlore.dev>
In-Reply-To: <200218@nixpkgs.nixlore.dev>
References: <200218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200218#issuecomment-1310195878
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is to remove kernel 4.9 now for unstable and the upcoming release, but keep the config bits around until after the branch-off, so if someone uses a downstream kernel that requires these options they can use that throughout 22.05, but we can get rid of them and get peace of mind in ~10 days.
