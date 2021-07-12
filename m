From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 12 Jul 2021 20:52:44 +0000
Message-ID: <124055.c878587089@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-878587089
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm currently trying this out.

How is one supposed to set `secretKeybaseFile` in production?

Because `DynamicUser` is used, I cannot know the user ID ahead of time that will need to read that file, and I certainly don't want to put it world-readable in the nix store.

Are there any pointers I could read about how one does that?
