From: "inexcode" <inexcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Thu, 14 Jul 2022 16:14:35 +0000
Message-ID: <170805.c1184633873@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1184633873
X-GitHub-Login: inexcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only `pleroma_ctl` fails. If configs are provided manually, pleroma fails to start. The only line in log is about that cookie.

On NixOS 21.11 pleroma didn't crash, and `pleroma_ctl instance gen` worked too. But it also had the line about cookie. Maybe it fails not because of cookie file?
