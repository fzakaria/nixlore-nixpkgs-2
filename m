From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers treat all timezones as UTC
Date: Sun, 03 Oct 2021 11:22:45 +0000
Message-ID: <105049.c932930906@nixpkgs.nixlore.dev>
In-Reply-To: <105049@nixpkgs.nixlore.dev>
References: <105049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105049#issuecomment-932930906
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this looks about right. Maybe we should see if we can steer glibc to look for zoneinfo in these two paths by default, instead of in the glibc output directly.
