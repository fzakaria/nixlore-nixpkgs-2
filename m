From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.x11.videoDrivers: Don't include vmware driver on non-x86 platforms
Date: Sun, 24 May 2020 15:36:44 +0000
Message-ID: <88718.r417369099@nixpkgs.nixlore.dev>
In-Reply-To: <88718@nixpkgs.nixlore.dev>
References: <88718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88718#pullrequestreview-417369099
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add an entry to the release notes mentioning this and directing people to set `options.virtualisation.vmware.guest.enable = true`, so we don't drop this silently.
