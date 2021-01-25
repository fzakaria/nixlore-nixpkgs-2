From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications attribute is not defined
Date: Mon, 25 Jan 2021 13:11:48 +0000
Message-ID: <110617.c766805912@nixpkgs.nixlore.dev>
In-Reply-To: <110617@nixpkgs.nixlore.dev>
References: <110617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110617#issuecomment-766805912
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving `kdeApplications` was on purpose. I am not sure whether we should keep the subset `kdeApplications`, because it may be harder to override.

`plasma5Packages` is an alias to the `libsForQt5` used to build the Plasma desktop.
