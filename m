From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonVPN official GUI client
Date: Mon, 13 Dec 2021 10:59:14 +0000
Message-ID: <140367.c992344459@nixpkgs.nixlore.dev>
In-Reply-To: <140367@nixpkgs.nixlore.dev>
References: <140367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140367#issuecomment-992344459
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation! I've tried it out. There are two issues:
1) The scaling of the application doesn't seem to respect HDPI settings (`GTK_SCALE` and `GTK_DPI_SCALE`).
2) It still doesn't work. I get the `Unknown error occurred. If the issue persists, please contact support.`-banner at the top. The only line in the console is this one:

```console
(.protonvpn-wrapped:189383): GLib-GIO-CRITICAL **: 11:56:24.761: g_dbus_proxy_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed
``` 

I'd like to help out more but I don't think that there are any logfiles at all.
