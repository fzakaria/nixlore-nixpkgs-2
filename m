From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Wed, 02 Jun 2021 22:50:43 +0000
Message-ID: <124901.c853432972@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-853432972
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having this issue too. It started happening in all the electron-based applications I use (VS Code, Signal Desktop, and also Matrix Element when I tried that out). It's got to be a fairly recent change, maybe within the last two or three weeks. I assume #120228 has the same underlying cause.

Just confirmed it and Element suffers from the same issue if run through XWayland, with the added detail that I get a "Firefox is already running but is not responding" error when attempting to open any link. Opening links works without issue in Element if using the experimental Wayland/Ozone backend.

Additionally, like originally mentioned, I am also running Discord through XWayland (since it does not yet use Electron >=12, required for Wayland support) and links also open correctly there, which makes it more puzzling, even.
