From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.18.0-zen1 -> 5.18.1-zen1, disable WERROR
Date: Sat, 04 Jun 2022 06:14:05 +0000
Message-ID: <176194.c1146547168@nixpkgs.nixlore.dev>
In-Reply-To: <176194@nixpkgs.nixlore.dev>
References: <176194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176194#issuecomment-1146547168
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original intent was just to disable WERROR, but I figured I'd bump the version while I was at it since there was a new release available. In hindsight, I'm not sure if the version bump should wait for the mainline kernel to be updated to 5.18.1 first, if that's the case just let me know and I can change it back :).
