From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: add support for tray icon
Date: Tue, 05 Oct 2021 01:18:05 +0000
Message-ID: <140515.c933981985@nixpkgs.nixlore.dev>
In-Reply-To: <140515@nixpkgs.nixlore.dev>
References: <140515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140515#issuecomment-933981985
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin thank you, that's good stuff.
I tested and there seems to be one issue. Potentially wrapper breaks some solar arg0 detection and solaar-cli runs GUI with no argument.
