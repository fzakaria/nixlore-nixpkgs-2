From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zint: init at 2.11.0
Date: Tue, 05 Jul 2022 09:48:29 +0000
Message-ID: <180047.c1174857605@nixpkgs.nixlore.dev>
In-Reply-To: <180047@nixpkgs.nixlore.dev>
References: <180047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180047#issuecomment-1174857605
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default CMake modules are being installed into the `out` output, which I don't think is correct behavior given that `dev` output exists and other distributions usually install these files in a separate `*-dev` package. I decided not to change this here, though. Maybe someone could enlighten me one why it is the default.
