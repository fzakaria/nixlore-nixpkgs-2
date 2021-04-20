From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.clion: add patchelf invocations for new binaries
Date: Tue, 20 Apr 2021 10:07:18 +0000
Message-ID: <119905.c823153040@nixpkgs.nixlore.dev>
In-Reply-To: <119905@nixpkgs.nixlore.dev>
References: <119905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119905#issuecomment-823153040
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to autoPatchelfHook and it seems to work out better. However since I am not using this tool actively I have not tested everything yet. Could you have a look?
