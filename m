From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdium: add support of wayland
Date: Mon, 30 Oct 2023 15:04:27 +0000
Message-ID: <207076.c1785417371@nixpkgs.nixlore.dev>
In-Reply-To: <207076@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076#issuecomment-1785417371
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why all these changes are needed. I have been running ferdium in wayland mode for a while and all I needed to do was add the flags `--ozone-platform-hint=auto` (as is the case with most electron apps). I have not been using ferdium for doing any calls though, is that why these changes are needed (to access microphone/webcam)?
