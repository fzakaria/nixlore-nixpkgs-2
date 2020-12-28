From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Mon, 28 Dec 2020 20:47:53 +0000
Message-ID: <90282.c751859404@nixpkgs.nixlore.dev>
In-Reply-To: <90282@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#issuecomment-751859404
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the font look like this for you (that's what it should look like)?

![xonotic20201228214259-00](https://user-images.githubusercontent.com/84968/103242237-d2a4de00-4955-11eb-86a0-0472588f1446.jpg)

You can render a video (usually used for rendering demos) by opening the console (shift-ESC) and entering `cl_capturevideo 1`. That starts recording. To end the recording enter `cl_capturevideo 0`

To test the UID tracking, join the `exe .pub | relaxed running | CTS/XDF` server and try to finish a map. If you have enabled "Allow player statistics to track your client" and "Allow player statistics to use your nickname" in the profile settings screen and you have these changes in then there will NOT appear a message in the console after finishing the map stating something like "player yada yada scored a new record but sadly it will be lost".

N.B. I'm eof.homs in-game.
