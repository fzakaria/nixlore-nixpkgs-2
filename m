From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferium: init at 4.1.1
Date: Thu, 19 May 2022 05:20:27 +0000
Message-ID: <173201.c1131212476@nixpkgs.nixlore.dev>
In-Reply-To: <173201@nixpkgs.nixlore.dev>
References: <173201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173201#issuecomment-1131212476
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might wanna disable darwin for now: https://logs.nix.ci/?key=nixos/nixpkgs.173201&attempt_id=32174c2a-65e6-42a6-9c23-ded86d81f98d.

E.g. by setting meta.platforms = lib.platforms.linux. Unless you plan to maintain darwin support or if someone volunteers.
