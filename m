From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 44 problems with Qt-applications
Date: Sat, 06 May 2023 08:11:38 +0000
Message-ID: <230097.c1537086082@nixpkgs.nixlore.dev>
In-Reply-To: <230097@nixpkgs.nixlore.dev>
References: <230097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230097#issuecomment-1537086082
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strawberry player is also affected. Outputs:
`10:08:56.258 DEBUG unknown                          Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway. `

When running: `QT_QPA_PLATFORM=wayland strawberry` drag and drop works, without that env variable drag and drop does not work.

Did not found a way that works on X11.
