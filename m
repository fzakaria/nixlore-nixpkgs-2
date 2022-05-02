From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Games Launcher Cannot see other installed protons, nor use proton
Date: Mon, 02 May 2022 23:43:18 +0000
Message-ID: <171077.c1115471874@nixpkgs.nixlore.dev>
In-Reply-To: <171077@nixpkgs.nixlore.dev>
References: <171077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171077#issuecomment-1115471874
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question that comes to mind that might be helpful to troubleshoot this (to see if this issue is from Legendary or the Heroic package): The legendary binary being used on your case is from the AppImage. Can you try running the same command but with the `legendary-gl`package on Nixpkgs? You can just copy the command on the first line and replace the `legendary` path.
