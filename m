From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Tue, 11 Jan 2022 09:26:16 +0000
Message-ID: <153540.c1009754549@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#issuecomment-1009754549
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * it suggests the following install script. Can you follow this recipe?
>       > install -Dm755 utils/novnc_proxy "$out/bin/novnc"
>       > install -dm755 "$out/share/webapps/novnc/"
>       > cp -a app core po vendor vnc.html karma.conf.js package.json vnc_lite.html "$out/share/webapps/novnc/"

I do agree with this. It makes sense to install the static content to a sub-directory so there is room to easily add other types of stuff (e.g., the helper scripts) in the future.
