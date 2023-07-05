From: "jacob-swanson" <jacob-swanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klipper-firmware not working due to missing board-link directory
Date: Wed, 05 Jul 2023 18:23:24 +0000
Message-ID: <241413.c1622260518@nixpkgs.nixlore.dev>
In-Reply-To: <241413@nixpkgs.nixlore.dev>
References: <241413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241413#issuecomment-1622260518
X-GitHub-Login: jacob-swanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to have an option like `services.klipper.firmwares.<mcu>.enableKlipperFlash` to enable/disable the `klipper-flash-<mcu>` command? In the description, you could tell the user to go check if their board supports flashing. That might help people like me from thinking the package was bugged.
