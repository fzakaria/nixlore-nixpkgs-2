From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 19:13:56 +0000
Message-ID: <197188.c1320950349@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320950349
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it would be helpful if others also describe the slowness in more detail, as could just mean anything. Ideally in the form of:

> 1. Run the nautilus command
> 2. Wait x seconds.
> 3. Window will appear.

Or

> 1. In the home directory, double click a folder icon.
> 2. View will become empty with “Loading…” in the status bar
> 3. After y seconds, the icons for the directory will appear.

@asbachb In your case it seems to be closer to the second example. Is there a “Loading…” in the status bar in between the two states you describe? Does it happen for other directories than home? Or when you refresh the HOME directory with `F5`? Do you use SSD or HDD? Do you have any custom icon theme installed?
