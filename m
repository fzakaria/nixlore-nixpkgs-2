From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: tracker-miners 3.5.1
Date: Fri, 28 Apr 2023 12:01:35 +0000
Message-ID: <228639.c1527462717@nixpkgs.nixlore.dev>
In-Reply-To: <228639@nixpkgs.nixlore.dev>
References: <228639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228639#issuecomment-1527462717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting `BTRFS subvolumes: true`, even though I do not use BTRFS so I assume this depends on the kernel version of the builder? (I am using `linuxPackages_latest`.) That does not really sound like a good idea since users can use completely different kernel version than Hydra.

Maybe it should be an `feature` and the check performed only when it is `auto`. Though I am not sure what the consequences are when incorrectly configured is used. Maybe it will need to be a runtime check instead?
