From: "dvtkrlbs" <dvtkrlbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Fri, 10 May 2024 06:38:38 +0000
Message-ID: <243448.c2103964463@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2103964463
X-GitHub-Login: dvtkrlbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked further on the issue and it seems like the necessary artifacts exists in flutter-wrapped but doesn't exist on flutter-unwrapped. Can't we just make sure that they exist in unwrapped? Simple folder diff with an downloaded sdk doesn't show distinct files.
