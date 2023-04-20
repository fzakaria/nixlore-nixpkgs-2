From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Thu, 20 Apr 2023 03:12:17 +0000
Message-ID: <93784.c1515651457@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-1515651457
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't say it was very important, I just said it's the behavior people will be expecting.

The platform git will work this way AFAIK, so some reasonable fraction of macOS users will expect it to continue to do so.

I'm not dogmatic about the change; it's more of a concern about doing something that creates a papercut everyone has to hit and wonder about and go seek help for creating support load here or over in nixos/nix or discourse or matrix.

It's possible I'm a dinosaur, but I can think of at least a few repos I'm still using it for, myself.

I'll ask in matrix to see if others can weigh in.
