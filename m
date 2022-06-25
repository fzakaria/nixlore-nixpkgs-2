From: "guy-who-googles" <guy-who-googles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nerd Dictation
Date: Sat, 25 Jun 2022 21:02:52 +0000
Message-ID: <176121.c1166361006@nixpkgs.nixlore.dev>
In-Reply-To: <176121@nixpkgs.nixlore.dev>
References: <176121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176121#issuecomment-1166361006
X-GitHub-Login: guy-who-googles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should maybe mention it's written in python & has the following dependencies:
* Python 3.
* The VOSK-API.
* parec command for recording from pulse-audio (default)
    * sox command as alternative
* xdotool (default, X11 only) 
    * or ydotool command to simulate keyboard input (supports X11 & Wayland)
