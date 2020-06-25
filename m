From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH won't work after sleep by inactivity in GNOME sessions
Date: Thu, 25 Jun 2020 13:40:17 +0000
Message-ID: <91351.c649547629@nixpkgs.nixlore.dev>
In-Reply-To: <91351@nixpkgs.nixlore.dev>
References: <91351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91351#issuecomment-649547629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think GNOME just uses the systemd’s suspend mechanism (should be equivalent to calling `systemctl suspend`). Not sure how `pm-suspend` differs – would have thought that uses systemd too, or maybe the other way round. It has been too long since I touched this stuff.

Could you try if `systemctl suspend` also prevents WoL?
