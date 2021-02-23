From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Tue, 23 Feb 2021 17:26:17 +0000
Message-ID: <108354.c784368816@nixpkgs.nixlore.dev>
In-Reply-To: <108354@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#issuecomment-784368816
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rinigus Any plans for a new osmscout-server release any time soon? Looks like I need a few of the unreleased commits for it to build against valhalla 3.1.0. (At a minimum, it needs the commit changing to C++14, otherwise std::max isn't constexpr. I assume it should have the "add Valhalla 3.1 config" commit too).

If not, no worries (don't want to rush you into releasing before you're ready). I can always either package from an unreleased commit or package the 1.17.1 release plus the required commits as patches.
