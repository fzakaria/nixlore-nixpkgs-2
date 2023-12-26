From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Tue, 26 Dec 2023 23:49:07 +0000
Message-ID: <241247.c1869826479@nixpkgs.nixlore.dev>
In-Reply-To: <241247@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#issuecomment-1869826479
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I added a `webHome` option to `services.transmission.webHome` which sets `TRANSMISSION_WEB_HOME` in the service's environment variables and updates the AppArmor rules as needed (no need for an override). This makes `extraAppArmorPaths` (added in https://github.com/NixOS/nixpkgs/pull/259663) redundant. Is it worth reverting that change to `transmission_4`?
