From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk{11,12,13,14}: disable JavaFX by default
Date: Tue, 06 Dec 2022 11:44:30 +0000
Message-ID: <203958.c1339197566@nixpkgs.nixlore.dev>
In-Reply-To: <203958@nixpkgs.nixlore.dev>
References: <203958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203958#issuecomment-1339197566
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the upstream unresolved issue: https://bugs.openjdk.org/browse/JDK-8230778
Another issue (https://bugs.openjdk.org/browse/JDK-8230779) claims that WebKit built with python3. I checked the openjdk/jfx repo (https://github.com/openjdk/jfx) and there's evidence of python3 support.

Is there a way to run a build with python3 to see what happens? I ask because doubt I can build javafx on my laptop.
