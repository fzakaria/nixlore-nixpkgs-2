From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.2.4 -> 2.2.5
Date: Sat, 27 Feb 2021 17:24:03 +0000
Message-ID: <113930.c787105941@nixpkgs.nixlore.dev>
In-Reply-To: <113930@nixpkgs.nixlore.dev>
References: <113930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113930#issuecomment-787105941
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. fishnet upstream progressed to version 2.2.6 in the meantime, however one of the dependencies for 2.2.6 now requires the newest rust stable 1.50.0 which is not merged yet (#112792). We should probably wait for the rust update and then update fishnet to 2.2.6 in one step.
