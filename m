From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonVPN official GUI client
Date: Mon, 13 Dec 2021 13:55:47 +0000
Message-ID: <140367.c992498890@nixpkgs.nixlore.dev>
In-Reply-To: <140367@nixpkgs.nixlore.dev>
References: <140367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140367#issuecomment-992498890
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. The scaling of the application doesn't seem to respect HDPI settings (`GTK_SCALE` and `GTK_DPI_SCALE`).

This one is difficult to troubleshoot because we are already using `wrapGAppsHook` to adapt whatever GTK settings the application uses. I might not be able to go further in knowing what to do, unfortunately.

> 2. It still doesn't work. I get the `Unknown error occurred. If the issue persists, please contact support.`-banner at the top. The only line in the console is this one:

I think for this case you'd rather contact support to see where to get the necessary logs to troubleshoot this. If you can obtain an answer of what is causing it, then we could check it if there is something missing on the packaging method.
