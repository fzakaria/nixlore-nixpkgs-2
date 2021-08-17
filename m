From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Tue, 17 Aug 2021 07:42:42 +0000
Message-ID: <107233.c900070530@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-900070530
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the error message is gone I don't think modifying the os-release file can have any better effect.

Two tips: 

1. Single window sharing works only with xwayland windows. (you can find them by starting xeyes, when the eyes move the window under the cursor is an xwayland window.) 

2. Zoom has two apparently equivalent executables. I needed to add a second identical wrapper for the binary called "zoom" to consistently have it working.
