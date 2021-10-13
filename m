From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM start failed, possibly related to wpa_supplicant
Date: Wed, 13 Oct 2021 22:30:39 +0000
Message-ID: <99184.c942768128@nixpkgs.nixlore.dev>
In-Reply-To: <99184@nixpkgs.nixlore.dev>
References: <99184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99184#issuecomment-942768128
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm seeing this on Framework laptop. NixOS freshly installed from 21.05.3774.
"WiFi: Intel® Wi-Fi 6E AX210 vPro®" if that's relevant. System boots, there is a bunch of console messages with "OK", last of them being:
> Started Session c1 of user gdm.

And that's it, it hangs without switching to the login prompt, doesn't react to any buttons :/
