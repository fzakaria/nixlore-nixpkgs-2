From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "irrd: init at 4.2.6"
Date: Thu, 13 Jul 2023 16:52:17 +0000
Message-ID: <242957.c1634575944@nixpkgs.nixlore.dev>
In-Reply-To: <242957@nixpkgs.nixlore.dev>
References: <242957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242957#issuecomment-1634575944
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What will we do about 23.05?

I am for the solution that presents the least breaking change to the user.
Either we just update the lockfile from time to time for the rest of the release cycle (I could take care of that), or we can backport the new packaging once it is done.
