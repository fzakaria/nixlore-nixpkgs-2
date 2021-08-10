From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Tue, 10 Aug 2021 19:31:15 +0000
Message-ID: <133414.c896260166@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896260166
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea at all what's going on, but maybe to start collecting data…

Have you looked in the system logs to check if anything possibly relevant is there right before the next boot?

Do you use Wayland or Xorg? If Wayland, which composer?

Can you forward the email to yourself? Does selecting the same part in the forwarded email and trying to reply also lead to reboot? (I wonder if selecting first half/second half and bisecting like that could lead to a somewhat understandable «selecting this specific text and replying crashes half of the time»… but no idea if specific text selected or message identity is the relevant part).
