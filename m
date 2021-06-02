From: "marin-m" <marin-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] songrec: init at 0.1.8
Date: Wed, 02 Jun 2021 05:29:28 +0000
Message-ID: <125243.c852735811@nixpkgs.nixlore.dev>
In-Reply-To: <125243@nixpkgs.nixlore.dev>
References: <125243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125243#issuecomment-852735811
X-GitHub-Login: marin-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

FYI, including `ffmpeg` in the package dependencies is suggested, if not a problem. Being able to call the external `ffmpeg` binary allows the GUI to decode more audio formats, when decoding from a file rather than from the device's microphone.
