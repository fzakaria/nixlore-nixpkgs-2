From: "ryuheechul" <ryuheechul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen when turning on a display connected via DisplayPort
Date: Mon, 04 Mar 2024 05:06:50 +0000
Message-ID: <109289.c1975741185@nixpkgs.nixlore.dev>
In-Reply-To: <109289@nixpkgs.nixlore.dev>
References: <109289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109289#issuecomment-1975741185
X-GitHub-Login: ryuheechul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(maybe not strictly the same issue) but just in case someone is having similar experience for the first time, in my case the fix was [just simply to delete `.config/monitors.xml*`](https://askubuntu.com/a/1450629/1666783) and reboot.
