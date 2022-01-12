From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dunst service crashes on launch
Date: Wed, 12 Jan 2022 09:53:12 +0000
Message-ID: <154318.c1010856654@nixpkgs.nixlore.dev>
In-Reply-To: <154318@nixpkgs.nixlore.dev>
References: <154318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154318#issuecomment-1010856654
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I patch the `dunst.service` file with an overlay to add the line `Environment=DISPLAY=:1`, then the service starts and behaves correctly.
