From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: unstable-2022-08-13 -> unstable-2022-11-02
Date: Thu, 27 Oct 2022 14:35:19 +0000
Message-ID: <196821.c1293622596@nixpkgs.nixlore.dev>
In-Reply-To: <196821@nixpkgs.nixlore.dev>
References: <196821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196821#issuecomment-1293622596
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the logs of my invidious instance and those errors have been logged going back to at least 23 October (it doesn’t go further back because invidious logged over 4 million (!) entries since then (almost exclusively that specific error) which accounts for almost all of my journal quota of 4 GiB). That means this is not introduced by this update, so I think it is good to update this new because this probably fixes other issues. Once the crystal update is merged, the error should ideally be fixed without any changes to invidious.
