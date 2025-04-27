From: "TheRedHerring95" <TheRedHerring95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Sun, 27 Apr 2025 10:28:01 +0000
Message-ID: <244934.c2833374976@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2833374976
X-GitHub-Login: TheRedHerring95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, forgot I needed to change from ${lib.getExe pkgs.handbrake} to ${pkgs.handbrake}/bin/ghb 🤦‍♂ 

Ah, that's for the UI but still doesn't add it to the applications list. Probably because its Write_Shell_Application 🤦‍♂ Is there a way to add it to the applications list? All good if not, I just figured it was worth checking, particularly if the latter question should work as well.

Also, out of curiosity, do you know if that will also work for other applications that may not have HW accelleration and such working for me?
