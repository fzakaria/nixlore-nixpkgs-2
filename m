From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sun, 25 May 2025 08:21:04 +0000
Message-ID: <259641.c2907686222@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2907686222
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why updating the `PATH` for the user's systemd session would have any impact on opening links

`xdg-open` and xdg portals run as a systemd service, so without importing PATH to systemd, it won't know which apps are available, and which ones should be opened.
