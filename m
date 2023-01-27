From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireless: fix failure on missing config file
Date: Fri, 27 Jan 2023 12:56:15 +0000
Message-ID: <212685.c1406475089@nixpkgs.nixlore.dev>
In-Reply-To: <212685@nixpkgs.nixlore.dev>
References: <212685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212685#issuecomment-1406475089
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's exactly what the connman test does.

Ok, but that's in the context of connman. The logic is in wpa supplicant. While this change benefits connman, it's not limited to the use with connman.
