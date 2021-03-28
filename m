From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox (and maybe other GTK applications) file dialog does not correctly conform to DPI scaling
Date: Sun, 28 Mar 2021 19:33:58 +0000
Message-ID: <115144.c808947557@nixpkgs.nixlore.dev>
In-Reply-To: <115144@nixpkgs.nixlore.dev>
References: <115144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115144#issuecomment-808947557
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!. Next step at triaging I can imagine is probably finding something that uses the default GTK ColorChooserDialog or FontChooserDialog and checking if text there is wrong size… (presumably message dialogs are fine or you would have noticed that by now)
