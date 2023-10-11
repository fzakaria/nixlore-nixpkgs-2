From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeamViewer package missing systemd service
Date: Wed, 11 Oct 2023 08:44:22 +0000
Message-ID: <260390.c1757159835@nixpkgs.nixlore.dev>
In-Reply-To: <260390@nixpkgs.nixlore.dev>
References: <260390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260390#issuecomment-1757159835
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the teamviewerd.service file is manually deleted here: https://github.com/NixOS/nixpkgs/blob/f99e5f03cc0aa231ab5950a15ed02afec45ed51a/pkgs/applications/networking/remote/teamviewer/default.nix#L44C3-L51C137

[Later](https://github.com/NixOS/nixpkgs/blob/f99e5f03cc0aa231ab5950a15ed02afec45ed51a/pkgs/applications/networking/remote/teamviewer/default.nix#L81) in the same file, the existing two services are installed. I suppose its necessary to add install instructions for the teamviewerd.service
I dont know alot about systemd services and how they are installed, otherwise I would have made a pull request
