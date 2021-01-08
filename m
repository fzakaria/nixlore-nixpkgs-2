From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Fri, 08 Jan 2021 06:45:41 +0000
Message-ID: <106031.c756582180@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#issuecomment-756582180
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RPi 4 (with newer firmware) allows to boot from USB storage. This means one can boot from HDDs and SSDs, for which I'd prefer to stick with `ext4`. Could you add an option to keep using `ext4`?
