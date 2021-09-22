From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wpa_supplicant] Missing dbus dependency in service file...?
Date: Wed, 22 Sep 2021 14:35:17 +0000
Message-ID: <138900.c924991656@nixpkgs.nixlore.dev>
In-Reply-To: <138900@nixpkgs.nixlore.dev>
References: <138900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138900#issuecomment-924991656
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> journalctl -u wpa_supplicant in all test group are -- No entries --.

Uhm, this is suspicous: it looks like as if the service were masked.
If it failed to start, the log would at least contains something.

Why did you close the issue?
