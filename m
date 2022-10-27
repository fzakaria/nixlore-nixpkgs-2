From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RustDesk build panics at "could not find system library 'xi'"
Date: Thu, 27 Oct 2022 14:12:06 +0000
Message-ID: <197977.c1293587065@nixpkgs.nixlore.dev>
In-Reply-To: <197977@nixpkgs.nixlore.dev>
References: <197977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197977#issuecomment-1293587065
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the quick reply! I just opened my computer and tried to apply the override, but the result is the exact same.

> Keep in mind that `rustdesk` does not work in wayland as far as I know

Yes, RustDesk is unable to record the screen and to send keystrokes to most of the Wayland composers, but, since I plan to only connect to remote PCs, this limitation shouldn't be a problem.
