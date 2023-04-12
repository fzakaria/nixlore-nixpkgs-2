From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs: Cannot open links from vscode-fhs under KDE Plasma 5
Date: Wed, 12 Apr 2023 16:38:30 +0000
Message-ID: <145354.c1505589355@nixpkgs.nixlore.dev>
In-Reply-To: <145354@nixpkgs.nixlore.dev>
References: <145354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145354#issuecomment-1505589355
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I installed the package xdg-utils through home manager and it worked, it looked like (in my case) that the xdg-open hooks that opens browser and apps was not working, and looking into it and searching I found out that other non-electron apps that tried to open the browser and when they were supposed to be opened from the browser, were not working...
like @CnTeng said
