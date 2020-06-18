From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gns3: fix build and crash
Date: Thu, 18 Jun 2020 17:30:13 +0000
Message-ID: <90631.c646202120@nixpkgs.nixlore.dev>
In-Reply-To: <90631@nixpkgs.nixlore.dev>
References: <90631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90631#issuecomment-646202120
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it doesn't crash sometimes might be due to the missing QT5 dependency being accessible system-wide already because of another package the user installed.

IMO having to download 1.5GiB (though I only had to download a few MiB) is a lot better than having the application crash on you, needing to google a Nixpkgs issue with a solution and then having to install qt5Full manually.

If we find the actual dependency later, we can reduce the closure size again.
