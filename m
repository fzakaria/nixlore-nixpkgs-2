From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: init at 25.5.1
Date: Mon, 14 Mar 2022 23:47:48 +0000
Message-ID: <157921.c1067418364@nixpkgs.nixlore.dev>
In-Reply-To: <157921@nixpkgs.nixlore.dev>
References: <157921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157921#issuecomment-1067418364
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 I've found itch crashes if I attempt to add another install location (Preferences -> Manage install locations -> Add location); the logs don't show anything revealing but I'm going to _guess_ that electron might be missing some dynamically-loaded dependency that is needed for the file picker.
