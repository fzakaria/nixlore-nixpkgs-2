From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Sat, 14 Oct 2023 06:37:38 +0000
Message-ID: <260995.c1762666091@nixpkgs.nixlore.dev>
In-Reply-To: <260995@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#issuecomment-1762666091
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to make some changes to make it compile and also to ensure the desktop items are installed. 

I am also on wayland (sway) and I observed two problems:
- The app opens and the debug tools of chrome are automatically opened
- The app randomly crashes at startup

Do you think it comes from electron or the app itself?
I have a long list of problems with electron-based apps, really hate them.
