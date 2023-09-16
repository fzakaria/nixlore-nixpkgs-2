From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 3.1.1 -> 4.0.0, fix update script
Date: Sat, 16 Sep 2023 15:09:59 +0000
Message-ID: <255431.c1722250054@nixpkgs.nixlore.dev>
In-Reply-To: <255431@nixpkgs.nixlore.dev>
References: <255431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255431#issuecomment-1722250054
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty important update: because of https://github.com/matrix-org/matrix-appservice-discord/issues/896, until the update to 4.0.0, the bridge will be broken (not be able to send anything on the Matrix side), though there is a workaround.
