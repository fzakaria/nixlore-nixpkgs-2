From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle has poor handling of Java versions
Date: Sat, 05 Jun 2021 17:46:33 +0000
Message-ID: <125819.c855272803@nixpkgs.nixlore.dev>
In-Reply-To: <125819@nixpkgs.nixlore.dev>
References: <125819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125819#issuecomment-855272803
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line in `all-packages.nix` making Gradle use Java 8 references #89731. ~~However, as far as I can tell, that PR provides no explanation for why keeping Gradle on Java 8 was necessary.~~ I misread the PR description, never mind.
