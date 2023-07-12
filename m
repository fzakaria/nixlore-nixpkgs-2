From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Wed, 12 Jul 2023 20:03:17 +0000
Message-ID: <240974.r1527146236@nixpkgs.nixlore.dev>
In-Reply-To: <240974@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#pullrequestreview-1527146236
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

x86_64-linux - built and ran successfully
aarch64-linux - built

`meta.platforms` should probably be set to Linux only, or the pipewire dependencies guarded to only Linux. As-is pipewire prevents Darwin from building.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
