From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailnag: enable to configure plugins
Date: Thu, 30 Jul 2020 01:53:33 +0000
Message-ID: <94202.c666032742@nixpkgs.nixlore.dev>
In-Reply-To: <94202@nixpkgs.nixlore.dev>
References: <94202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94202#issuecomment-666032742
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since changing from the 1.3.0 to the 2.0.0 mailnag release, I have been unable save my mail passwords between log ins.
Each time i run mailnag-config the passwords fields show up as empty.  Before they were filled with the starred echoed strings representing the current password.  Seahorse (which is also linked with libsecret) shows the contents of my key ring with entries for mailnag (Which I assume were placed there by the previous version).  Once I enter the passwords mailnag runs correctly until I log out.  When I log in again and mailnag starts up it shows password errors.  I can reenter them with mailnag-config but ...  [goto line 2]
