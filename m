From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-usbloader: init at 7.0
Date: Sat, 29 Jul 2023 11:46:57 +0000
Message-ID: <245931.c1656712310@nixpkgs.nixlore.dev>
In-Reply-To: <245931@nixpkgs.nixlore.dev>
References: <245931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245931#issuecomment-1656712310
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah hmm. Aarch64 is not happy about the missing javafx libs. It seems i might need to fix that too.

`Could not resolve dependencies for project loper:ns-usbloader:jar:7.0: The following artifacts could not be resolved: org.openjfx:javafx-graphics:jar:linux-aarch64:19.0.2.1 (absent), org.openjfx:javafx-base:jar:linux-aarch64:19.0.2.1 (absent), org.openjfx:javafx-controls:jar:linux-aarch64:19.0.2.1 (absent), org.openjfx:javafx-fxml:jar:linux-aarch64:19.0.2.1 (absent): Cannot access redrise (https://repo.redrise.ru/releases) in offline mode and the artifact org.openjfx:javafx-graphics:jar:linux-aarch64:19.0.2.1 has not been downloaded from it before.`
