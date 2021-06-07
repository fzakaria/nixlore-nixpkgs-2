From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle has poor handling of Java versions
Date: Mon, 07 Jun 2021 20:39:46 +0000
Message-ID: <125819.c856241988@nixpkgs.nixlore.dev>
In-Reply-To: <125819@nixpkgs.nixlore.dev>
References: <125819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125819#issuecomment-856241988
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it seems I misunderstood what you were aiming at. How about overriding the JDK used for your Gradle?

Making this more flexible is what I was trying to do in https://github.com/NixOS/nixpkgs/pull/119444 but that's somewhat stalled. Maybe also worth considering. Happy to take your feedback and/or improvements there.
