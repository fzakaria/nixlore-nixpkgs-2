From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyrebird: init at 1.1.0
Date: Fri, 18 Sep 2020 04:54:17 +0000
Message-ID: <96895.c694649644@nixpkgs.nixlore.dev>
In-Reply-To: <96895@nixpkgs.nixlore.dev>
References: <96895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96895#issuecomment-694649644
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `pulseaudio` to PATH so it can find `pacmd`, blind guess that's what's missing? If that didn't fix it then I'd suspect the application having a problem with your audio setup: are you running Pulse & does `pacmd load-module module-null-sink sink_name=Lyrebird-Output` complete without errors if you run it?
