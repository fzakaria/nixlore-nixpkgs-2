From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] frigate: add hailo8l support
Date: Sun, 13 Dec 2026 22:54:04 +0000
Message-ID: <591153.c7682063702@nixpkgs.nixlore.dev>
In-Reply-To: <591153@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153#issuecomment-7682063702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a hailo8l group and make the allow group access to the device. Then add conditional the group conditionally to `SupplentaryGroups` on the systemd unit.
