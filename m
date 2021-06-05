From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle has poor handling of Java versions
Date: Sat, 05 Jun 2021 16:55:01 +0000
Message-ID: <125819.c855266227@nixpkgs.nixlore.dev>
In-Reply-To: <125819@nixpkgs.nixlore.dev>
References: <125819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125819#issuecomment-855266227
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw those, but if I understand correctly they only apply to compilation and not the Gradle daemon, so they wouldn't help with plugins requiring newer versions of Java (like https://github.com/FabricMC/fabric-loom).
